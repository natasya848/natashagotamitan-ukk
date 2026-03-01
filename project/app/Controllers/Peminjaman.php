<?php

namespace App\Controllers;

use App\Models\M_peminjaman;
use App\Models\M_detailpeminjaman;
use App\Models\M_Alat;

class Peminjaman extends BaseController
{
    protected $peminjaman;
    protected $detail;
    protected $alat;

    public function __construct()
    {
        $this->peminjaman = new M_peminjaman();
        $this->detail     = new M_detailpeminjaman();
        $this->alat       = new M_Alat();
    }

    public function index()
    {
        $session = session(); 
        $role = $session->get('role'); 

        writeLog('Mengunjungi halaman daftar peminjaman');

        $data = [
            'title' => 'Data Peminjaman',
            'peminjaman' => $this->peminjaman->getPeminjamanWithUser(),
            'role' => $role, 
        ];

        echo view('header');
        echo view('menu');
        echo view('peminjaman/table', $data);
        echo view('footer');
    }

    public function tambah()
    {
        writeLog('Mengunjungi halaman tambah peminjaman');

        $data = [
            'title' => 'Ajukan Peminjaman',
            'alat'  => $this->alat->where('kondisi', 'Baik')->findAll()
        ];
        echo view('header');
        echo view('menu');
        echo view('peminjaman/tambah', $data);
        echo view('footer');
    }

    public function simpan()
    {
        $session = session();
        $userId  = $session->get('id_user');

        $kode = 'PMJ-' . date('YmdHis'); 

        $this->peminjaman->insert([
            'kode_peminjaman'       => $kode,
            'id_user'               => $userId,
            'tanggal_pinjam'        => $this->request->getPost('tanggal_pinjam'),
            'tanggal_rencana_kembali'=> $this->request->getPost('tanggal_rencana_kembali'),
            'catatan'               => $this->request->getPost('catatan'),
            'status'                => 'menunggu'
        ]);

        $idPeminjaman = $this->peminjaman->getInsertID();

        $alatDipinjam = $this->request->getPost('id_alat');
        foreach($alatDipinjam as $idAlat){
            $this->detail->insert([
                'id_peminjaman'     => $idPeminjaman,
                'id_alat'           => $idAlat,
                'kondisi_saat_pinjam'=> $this->alat->find($idAlat)['kondisi'] ?? 'Baik'
            ]);
        }

        writeLog('Menambahkan peminjaman', "ID Peminjaman: $idPeminjaman");

        return redirect()->to('peminjaman')->with('success', 'Peminjaman berhasil diajukan');
    }

    public function edit($id)
    {
        $peminjaman = $this->peminjaman->find($id);
        if (!$peminjaman) {
            writeLog('Gagal mengedit peminjaman', "ID Peminjaman tidak ditemukan: $id");
            return redirect()->to('peminjaman')->with('error', 'Data tidak ditemukan');
        }

        writeLog('Mengunjungi halaman edit peminjaman', "ID Peminjaman: $id");

        $data = [
            'title'       => 'Edit Peminjaman',
            'peminjaman'  => $peminjaman,
            'detail'      => $this->detail->getDetailWithAlat($id),
            'alat'        => $this->alat->where('kondisi', 'Baik')->findAll()
        ];
        echo view('header');
        echo view('menu');
        echo view('peminjaman/edit', $data);
        echo view('footer');
    }

    public function update($id)
    {
        $statusBaru = $this->request->getPost('status');

        $detailLama = $this->detail
            ->where('id_peminjaman', $id)
            ->findAll();

        foreach ($detailLama as $d) {
            $this->alat->update($d['id_alat'], [
                'status' => 'Tersedia'
            ]);
        }

        $this->peminjaman->update($id, [
            'tanggal_pinjam'          => $this->request->getPost('tanggal_pinjam'),
            'tanggal_rencana_kembali' => $this->request->getPost('tanggal_rencana_kembali'),
            'catatan'                 => $this->request->getPost('catatan'),
            'status'                  => $statusBaru,
        ]);

        $this->detail->where('id_peminjaman', $id)->delete();

        $alatDipinjam = $this->request->getPost('id_alat') ?? [];

        foreach ($alatDipinjam as $idAlat) {

            $kondisiAlat = $this->alat->find($idAlat)['kondisi'] ?? 'Baik';

            $this->detail->insert([
                'id_peminjaman'       => $id,
                'id_alat'             => $idAlat,
                'kondisi_saat_pinjam' => $kondisiAlat
            ]);

            if ($statusBaru == 'disetujui') {
                $this->alat->update($idAlat, [
                    'status' => 'Dipinjam'
                ]);
            } else {
                $this->alat->update($idAlat, [
                    'status' => 'Tersedia'
                ]);
            }
        }

        writeLog('Memperbarui peminjaman + sinkron status alat',
            "ID Peminjaman: $id, Status: $statusBaru");

        return redirect()->to('peminjaman')
            ->with('success', 'Data peminjaman & status alat berhasil diperbarui');
    }

    public function hapus($id)
    {
        $this->peminjaman->delete($id);
        writeLog('Menghapus peminjaman', "ID Peminjaman: $id");
        return redirect()->to('peminjaman')->with('success', 'Peminjaman berhasil dihapus');
    }

    public function setuju($id)
    {
        $session = session();
        $idUser = $session->get('id_user');
        $role   = $session->get('role'); 

        if ($role !== 'Petugas') {
            writeLog('Percobaan menyetujui peminjaman gagal', "ID Peminjaman: $id, User ID: $idUser");
            return redirect()->to('peminjaman')->with('error', 'Hanya Petugas yang dapat menyetujui peminjaman');
        }

        $detailAlat = $this->detail
            ->where('id_peminjaman', $id)
            ->findAll();

        if (!$detailAlat) {
            return redirect()->to('peminjaman')
                ->with('error', 'Detail alat tidak ditemukan');
        }

        $this->peminjaman->update($id, [
            'status'              => 'disetujui',
            'disetujui_oleh'      => $idUser,
            'tanggal_persetujuan' => date('Y-m-d H:i:s')
        ]);

        foreach ($detailAlat as $d) {
            $this->alat->update($d['id_alat'], [
                'status' => 'Dipinjam'
            ]);
        }

        writeLog('Menyetujui peminjaman & update status alat', 
            "ID Peminjaman: $id, Disetujui oleh User ID: $idUser");

        return redirect()->to('peminjaman')
            ->with('success', 'Peminjaman disetujui dan status alat diperbarui');
    }

    public function tolak($id)
    {
        $session = session();
        $idUser = $session->get('id_user');
        $role   = $session->get('role');

        if ($role !== 'Petugas') {
            writeLog('Percobaan menolak peminjaman gagal', "ID Peminjaman: $id, User ID: $idUser");
            return redirect()->to('peminjaman')->with('error', 'Hanya Petugas yang dapat menolak peminjaman');
        }

        $this->peminjaman->update($id, [
            'status'             => 'ditolak',
            'disetujui_oleh'     => $idUser,
            'tanggal_persetujuan'=> date('Y-m-d H:i:s')
        ]);

        writeLog('Menolak peminjaman', "ID Peminjaman: $id, Ditolak oleh User ID: $idUser");

        return redirect()->to('peminjaman')->with('success', 'Peminjaman ditolak');
    }

    public function selesai($id)
    {
        $session = session();
        $idUser = $session->get('id_user');
        $role   = $session->get('role');

        if ($role !== 'Petugas') {
            return redirect()->to('peminjaman')
                ->with('error', 'Hanya Petugas yang dapat menyelesaikan peminjaman');
        }

        $peminjaman = $this->peminjaman->find($id);

        if (!$peminjaman || $peminjaman['status'] !== 'disetujui') {
            return redirect()->to('peminjaman')
                ->with('error', 'Peminjaman tidak dapat diselesaikan');
        }

        $this->peminjaman->update($id, [
            'status' => 'selesai'
        ]);

        $detailAlat = $this->detail
            ->where('id_peminjaman', $id)
            ->findAll();

        foreach ($detailAlat as $d) {
            $this->alat->update($d['id_alat'], [
                'status' => 'tersedia'
            ]);
        }

        writeLog('Menyelesaikan peminjaman & mengembalikan alat',
            "ID Peminjaman: $id oleh User ID: $idUser");

        return redirect()->to('peminjaman')
            ->with('success', 'Peminjaman selesai dan alat dikembalikan');
    }

    public function detail($id)
    {
        writeLog('Mengunjungi detail peminjaman', "ID Peminjaman: $id");

        $data = [
            'title' => 'Detail Peminjaman',
            'peminjaman' => $this->peminjaman->find($id),
            'detail'     => $this->detail->getDetailWithAlat($id)
        ];

        echo view('header');
        echo view('menu');
        echo view('peminjaman/detail', $data);
        echo view('footer');
    }
}