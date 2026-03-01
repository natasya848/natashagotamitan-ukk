<?php

namespace App\Controllers;
use App\Models\M_pengembalian;
use App\Models\M_peminjaman;
use App\Models\M_alat;
use App\Models\M_detailpeminjaman;

class Pengembalian extends BaseController
{
    protected $pengembalian;
    protected $peminjaman;
    protected $alat;
    protected $detailPeminjaman;

    public function __construct()
    {
        $this->pengembalian = new M_pengembalian();
        $this->peminjaman   = new M_peminjaman();
        $this->alat         = new M_alat();
        $this->detailPeminjaman = new M_detailpeminjaman();
    }

    public function index()
    {
        $session = session();
        writeLog('Mengunjungi halaman daftar pengembalian');

        $data = [
            'title'        => 'Data Pengembalian',
            'pengembalian' => $this->pengembalian->getPengembalianWithPeminjaman(),
            'role'         => $session->get('role')
        ];

        echo view('header');
        echo view('menu');
        echo view('pengembalian/table', $data);
        echo view('footer');
    }

    public function tambah()
    {
        $builder = $this->peminjaman->builder();
        $peminjaman = $builder
            ->select('peminjaman.*, users.nama AS nama_user')
            ->join('users', 'peminjaman.id_user = users.id_user')
            ->where('peminjaman.status', 'disetujui')
            ->get()
            ->getResultArray();

        writeLog('Mengunjungi halaman tambah pengembalian');

        $data = [
            'title' => 'Tambah Pengembalian',
            'peminjaman' => $peminjaman
        ];

        echo view('header');
        echo view('menu');
        echo view('pengembalian/tambah', $data);
        echo view('footer');
    }

    public function simpan()
    {
        $session = session();
        $idPetugas = $session->get('id_user');

        $this->pengembalian->insert([
            'id_peminjaman'       => $this->request->getPost('id_peminjaman'),
            'tanggal_kembali'     => $this->request->getPost('tanggal_kembali'),
            'diterima_oleh'       => $idPetugas,
            'kondisi_saat_kembali'=> $this->request->getPost('kondisi_saat_kembali'),
            'catatan'             => $this->request->getPost('catatan'),
            'status_verifikasi'   => 'menunggu'
        ]);

        $idPengembalian = $this->pengembalian->getInsertID();
        writeLog('Menambahkan pengembalian', "ID Pengembalian: $idPengembalian");

        return redirect()->to('pengembalian')->with('success', 'Pengembalian berhasil ditambahkan');
    }

    public function edit($id)
    {
        $pengembalian = $this->pengembalian->find($id);
        if (!$pengembalian) {
            writeLog('Gagal mengedit pengembalian', "ID Pengembalian tidak ditemukan: $id");
            return redirect()->to('pengembalian')->with('error', 'Data tidak ditemukan');
        }

        $builder = $this->peminjaman->builder();
        $peminjaman = $builder
            ->select('peminjaman.*, users.nama AS nama_user')
            ->join('users', 'peminjaman.id_user = users.id_user')
            ->where('peminjaman.status', 'disetujui')
            ->get()
            ->getResultArray();

        writeLog('Mengunjungi halaman edit pengembalian', "ID Pengembalian: $id");

        $data = [
            'title'        => 'Edit Pengembalian',
            'pengembalian' => $pengembalian,
            'peminjaman'   => $peminjaman
        ];

        echo view('header');
        echo view('menu');
        echo view('pengembalian/edit', $data);
        echo view('footer');
    }

    public function update($id)
    {
        $this->pengembalian->update($id, [
            'id_peminjaman'       => $this->request->getPost('id_peminjaman'),
            'tanggal_kembali'     => $this->request->getPost('tanggal_kembali'),
            'kondisi_saat_kembali'=> $this->request->getPost('kondisi_saat_kembali'),
            'catatan'             => $this->request->getPost('catatan'),
        ]);

        writeLog('Memperbarui pengembalian', "ID Pengembalian: $id");

        return redirect()->to('pengembalian')->with('success', 'Data pengembalian berhasil diperbarui');
    }

    public function hapus($id)
    {
        $this->pengembalian->delete($id);
        writeLog('Menghapus pengembalian', "ID Pengembalian: $id");

        return redirect()->to('pengembalian')->with('success', 'Pengembalian berhasil dihapus');
    }

    public function verifikasi($id)
{
    $session = session();
    if ($session->get('role') != 'Petugas') {
        writeLog('Percobaan verifikasi pengembalian gagal', "ID Pengembalian: $id, User ID: ".$session->get('id_user'));
        return redirect()->to('pengembalian')->with('error', 'Hanya petugas yang dapat memverifikasi');
    }

    $idPetugas = $session->get('id_user');

    // Update status verifikasi pengembalian
    $this->pengembalian->update($id, [
        'status_verifikasi' => 'selesai',
        'diterima_oleh'    => $idPetugas
    ]);

    // Ambil id_peminjaman dari pengembalian
    $peminjaman = $this->pengembalian->find($id);
    $idPeminjaman = $peminjaman['id_peminjaman'];

    // Update status peminjaman menjadi selesai
    $this->peminjaman->update($idPeminjaman, [
        'status' => 'selesai'
    ]);

    // Ambil semua detail alat dari detail_peminjaman
    $detailAlat = $this->detailPeminjaman->where('id_peminjaman', $idPeminjaman)->findAll();

    // Update status alat menjadi tersedia
    foreach ($detailAlat as $d) {
        $this->alat->update($d['id_alat'], [
            'status' => 'tersedia'
        ]);
    }

    writeLog('Memverifikasi pengembalian', "ID Pengembalian: $id, Diverifikasi oleh User ID: $idPetugas");

    return redirect()->to('pengembalian')->with('success', 'Pengembalian berhasil diverifikasi');
}

    public function detail($id)
    {
        writeLog('Mengunjungi detail pengembalian', "ID Pengembalian: $id");

        $data = [
            'title'        => 'Detail Pengembalian',
            'pengembalian' => $this->pengembalian->getDetailPengembalian($id)
        ];

        echo view('header');
        echo view('menu');
        echo view('pengembalian/detail', $data);
        echo view('footer');
    }
}