<?php

namespace App\Controllers;

use App\Models\M_user;
use App\Models\M_alat;
use App\Models\M_peminjaman;
use App\Models\M_detailpeminjaman;
use App\Models\M_pengembalian;
use CodeIgniter\HTTP\RedirectResponse;

class Masyarakat extends BaseController
{
    protected $session;
    protected $M_user;
    protected $M_alat;
    protected $M_peminjaman;
    protected $M_detail;
    protected $M_pengembalian;

    public function __construct()
    {
        $this->session = \Config\Services::session();
        $this->M_user = new M_user();
        $this->M_alat = new M_alat();
        $this->M_peminjaman = new M_peminjaman();
        $this->M_detail = new M_detailpeminjaman();
        $this->M_pengembalian = new M_pengembalian();

        if (!$this->session->get('isLoggedIn') || $this->session->get('role') !== 'Masyarakat') {
            return redirect()->to('/login');
        }
    }

    public function index()
    {
        $id_user = $this->session->get('id_user');
        if (!$id_user) {
            return redirect()->to('login');
        }

        $data['user'] = $this->M_user->find($id_user);
        if (!$data['user']) {
            return redirect()->to('login');
        }

       $data['powerbank'] = $this->M_alat
            ->select('alat.*, kategori.nama_kategori')
            ->join('kategori', 'kategori.id_kategori = alat.id_kategori')
            ->where('alat.kondisi', 'Baik')
            ->where('alat.status', 'tersedia')
            ->where('alat.deleted_at', null)
            ->where('alat.foto IS NOT NULL')
            ->orderBy('alat.id_alat', 'DESC')
            ->findAll();

        $data['total_alat'] = $this->M_alat->countAllResults(false);

        $data['total_tersedia'] = $this->M_alat
            ->where('status', 'tersedia')
            ->where('kondisi', 'Baik')
            ->countAllResults();

        $data['total_dipinjam'] = $this->M_alat
            ->where('status', 'dipinjam')
            ->countAllResults();

        $data['total_peminjaman_user'] = $this->M_peminjaman
            ->where('id_user', $id_user)
            ->countAllResults();

        $data['riwayat'] = $this->M_peminjaman
            ->select('peminjaman.*, alat.nama_alat, alat.kapasitas, detail_peminjaman.jumlah')
            ->join('detail_peminjaman', 'detail_peminjaman.id_peminjaman = peminjaman.id_peminjaman')
            ->join('alat', 'alat.id_alat = detail_peminjaman.id_alat')
            ->where('peminjaman.id_user', $id_user)
            ->orderBy('peminjaman.id_peminjaman', 'DESC')
            ->findAll();

        return view('masyarakat/index', $data);
    }

    public function pinjam($id_alat)
    {
        $session = session();
        $id_user = $session->get('id_user');

        if (!$id_user) {
            return redirect()->to('login');
        }

        $alat = $this->M_alat
            ->select('alat.*, kategori.nama_kategori')
            ->join('kategori', 'kategori.id_kategori = alat.id_kategori')
            ->where('alat.id_alat', $id_alat)
            ->where('alat.status', 'Tersedia')
            ->first();

        if (!$alat) {
            return redirect()->to('masyarakat')
                ->with('error', 'Alat tidak tersedia');
        }

        $data = [
            'title' => 'Form Peminjaman',
            'alat'  => $alat
        ];

        return view('masyarakat/pinjam', $data);
    }

    public function simpan_pinjam()
{
    $session = session();
    $id_user = $session->get('id_user');

    // ambil id alat dan jumlah dari form
    $id_alat = $this->request->getPost('id_alat');
    $jumlah  = (int) $this->request->getPost('jumlah'); // jumlah dipinjam

    if ($jumlah <= 0) {
        return redirect()->back()->with('error', 'Jumlah peminjaman tidak boleh 0');
    }

    // generate kode peminjaman
    $kode = 'PMJ-' . date('YmdHis');

    // insert ke tabel peminjaman
    $this->M_peminjaman->insert([
        'kode_peminjaman'         => $kode,
        'id_user'                 => $id_user,
        'tanggal_pinjam'          => $this->request->getPost('tanggal_pinjam'),
        'tanggal_rencana_kembali' => $this->request->getPost('tanggal_rencana_kembali'),
        'catatan'                 => $this->request->getPost('catatan'),
        'status'                  => 'menunggu'
    ]);

    $idPeminjaman = $this->M_peminjaman->getInsertID();

    // ambil data alat saat ini
    $alatData = $this->M_alat->find($id_alat);

    if (!$alatData || $alatData['stok'] < $jumlah) {
        return redirect()->back()->with('error', 'Stok alat tidak mencukupi');
    }

    // insert ke detail peminjaman, sertakan jumlah
    $this->M_detail->insert([
        'id_peminjaman'       => $idPeminjaman,
        'id_alat'             => $id_alat,
        'jumlah'              => $jumlah,
        'kondisi_saat_pinjam' => $alatData['kondisi']
    ]);

    // update stok alat
    $this->M_alat->update($id_alat, [
        'stok' => $alatData['stok'] - $jumlah,
        'status' => ($alatData['stok'] - $jumlah == 0) ? 'stok habis' : $alatData['status']
    ]);

    return redirect()->to('masyarakat')
        ->with('success', 'Peminjaman berhasil diajukan');
}

    public function simpan_pengembalian()
    {
        $pengembalianModel = new \App\Models\M_pengembalian();
        $peminjamanModel   = new \App\Models\M_peminjaman();

        $id_peminjaman = $this->request->getPost('id_peminjaman');

        $data = [
            'id_peminjaman' => $id_peminjaman,
            'tanggal_kembali' => $this->request->getPost('tanggal_kembali'),
            'kondisi_saat_kembali' => $this->request->getPost('kondisi_saat_kembali'),
            'catatan' => $this->request->getPost('catatan'),
            'status_verifikasi' => 'menunggu'
        ];

        $pengembalianModel->insert($data);

        $peminjamanModel->update($id_peminjaman, [
            'status' => 'selesai'
        ]);

        return redirect()->back()->with('success','Pengembalian berhasil dikirim.');
    }
}
