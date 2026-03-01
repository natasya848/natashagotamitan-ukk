<?php
namespace App\Controllers;

use App\Models\M_alat;
use App\Models\M_kategori;
use CodeIgniter\Controller;

class Alat extends BaseController
{
    protected $alat;

    public function __construct()
    {
        $this->alat = new M_alat();
        $this->kategori = new M_kategori();
        helper('log_helper'); 
    }

   public function index()
    {
        $data = [
            'title' => 'Daftar Alat',
            'alat'  => $this->alat
                ->select('alat.*, kategori.nama_kategori')
                ->join('kategori', 'kategori.id_kategori = alat.id_kategori', 'left')
                ->findAll()
        ];

        writeLog('Mengunjungi Halaman Data Alat');
        
        echo view('header');
        echo view('menu');
        echo view('alat/table', $data);
        echo view('footer');
    }

    public function tambah()
    {
        $data = [
            'title'     => 'Tambah Alat',
            'kategori'  => $this->kategori->findAll() 
        ];

        writeLog('Mengunjungi Halaman Tambah Alat');

        echo view('header');
        echo view('menu');
        echo view('alat/tambah', $data);
        echo view('footer');
    }

    public function simpan()
    {
        $fileFoto = $this->request->getFile('foto');
        $namaFoto = null;

        if ($fileFoto && $fileFoto->isValid() && !$fileFoto->hasMoved()) {
            $namaFoto = $fileFoto->getRandomName();
            $fileFoto->move('uploads/alat/', $namaFoto);
        }

        $inputData = [
            'kode_alat'   => $this->request->getPost('kode_alat'),
            'nama_alat'   => $this->request->getPost('nama_alat'),
            'id_kategori' => $this->request->getPost('id_kategori'),
            'kapasitas'   => $this->request->getPost('kapasitas'),
            'kondisi'     => $this->request->getPost('kondisi'),
            'status'      => $this->request->getPost('status'),
            'lokasi'      => $this->request->getPost('lokasi'),
            'foto'        => $namaFoto
        ];

        $this->alat->insert($inputData);

        writeLog('Menambahkan Alat', 'Data: ' . json_encode($inputData));

        return redirect()->to('alat')->with('success', 'Data alat berhasil ditambahkan');
    }

    public function edit($id)
    {
        $alat = $this->alat->find($id);

        if (!$alat) {
            return redirect()->to('alat')->with('error', 'Data tidak ditemukan');
        }

        $data = [
            'title'    => 'Edit Alat',
            'alat'     => $alat,
            'kategori' => $this->kategori->findAll()
        ];
        writeLog('Mengunjungi Halaman Edit Alat', "ID Alat: $id");

        echo view('header');
        echo view('menu');
        echo view('alat/edit', $data);
        echo view('footer');
    }

    public function update($id)
    {
        $alatLama = $this->alat->find($id);

        if (!$alatLama) {
            return redirect()->to('alat')->with('error', 'Data tidak ditemukan');
        }

        $fileFoto = $this->request->getFile('foto');
        $namaFoto = $alatLama['foto'];

        if ($fileFoto && $fileFoto->isValid() && !$fileFoto->hasMoved()) {
            if ($alatLama['foto'] && file_exists('uploads/alat/' . $alatLama['foto'])) {
                unlink('uploads/alat/' . $alatLama['foto']);
            }

            $namaFoto = $fileFoto->getRandomName();
            $fileFoto->move('uploads/alat/', $namaFoto);
        }

        $inputData = [
            'kode_alat'   => $this->request->getPost('kode_alat'),
            'nama_alat'   => $this->request->getPost('nama_alat'),
            'id_kategori' => $this->request->getPost('id_kategori'),
            'kapasitas'   => $this->request->getPost('kapasitas'),
            'kondisi'     => $this->request->getPost('kondisi'),
            'status'      => $this->request->getPost('status'),
            'lokasi'      => $this->request->getPost('lokasi'),
            'foto'        => $namaFoto
        ];

        $this->alat->update($id, $inputData);

        writeLog('Memperbarui Alat', 'ID: ' . $id);

        return redirect()->to('alat')->with('success', 'Data alat berhasil diperbarui');
    }
    public function hapus($id)
    {
        $alat = $this->alat->find($id);

        if (!$alat) {
            writeLog('Gagal Hapus Alat', "ID $id tidak ditemukan");
            return redirect()->to('alat')->with('error', 'Data tidak ditemukan');
        }

        $this->alat->delete($id);

        writeLog('Menghapus Alat', 'Data: ' . json_encode($alat));

        return redirect()->to('alat')->with('success', 'Data alat berhasil dihapus');
    }
}