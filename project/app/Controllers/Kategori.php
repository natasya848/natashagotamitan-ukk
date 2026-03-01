<?php

namespace App\Controllers;

use App\Models\M_kategori;

class Kategori extends BaseController
{
    protected $kategoriModel;

    public function __construct()
    {
        $this->kategoriModel = new M_kategori();
        helper('log_helper'); 
    }

    public function index()
    {
        $data = [
            'title' => 'Daftar Kategori',
            'kategori' => $this->kategoriModel->findAll()
        ];

        writeLog('Mengunjungi Halaman Data Kategori');

        echo view('header');
        echo view('menu');
        echo view('kategori/table', $data);
        echo view('footer');
    }

    public function tambah()
    {
        $data = ['title' => 'Tambah Kategori'];

        writeLog('Mengunjungi Halaman Tambah Kategori');

        echo view('header');
        echo view('menu');
        echo view('kategori/tambah', $data);
        echo view('footer');
    }

    public function simpan()
    {
        $inputData = [
            'nama_kategori' => $this->request->getPost('nama_kategori'),
            'deskripsi'     => $this->request->getPost('deskripsi')
        ];

        $this->kategoriModel->insert($inputData);

        writeLog('Menambahkan Kategori', 'Data: ' . json_encode($inputData));

        return redirect()->to('kategori')->with('success', 'Kategori berhasil ditambahkan');
    }

    public function edit($id)
    {
        $kategori = $this->kategoriModel->find($id);

        if (!$kategori) {
            writeLog('Gagal Mengedit Kategori', "ID $id tidak ditemukan");
            return redirect()->to('kategori')->with('error', 'Data tidak ditemukan');
        }

        $data = [
            'title' => 'Edit Kategori',
            'kategori' => $kategori
        ];

        writeLog('Mengunjungi Halaman Edit Kategori', "ID Kategori: $id");

        echo view('header');
        echo view('menu');
        echo view('kategori/edit', $data);
        echo view('footer');
    }

    public function update($id)
    {
        $kategoriLama = $this->kategoriModel->find($id);

        if (!$kategoriLama) {
            writeLog('Gagal Update Kategori', "ID $id tidak ditemukan");
            return redirect()->to('kategori')->with('error', 'Data tidak ditemukan');
        }

        $inputData = [
            'nama_kategori' => $this->request->getPost('nama_kategori'),
            'deskripsi'     => $this->request->getPost('deskripsi')
        ];

        $this->kategoriModel->update($id, $inputData);

        writeLog('Memperbarui Kategori', 'ID: ' . $id . ', Data Lama: ' . json_encode($kategoriLama) . ', Data Baru: ' . json_encode($inputData));

        return redirect()->to('kategori')->with('success', 'Kategori berhasil diperbarui');
    }

    public function hapus($id)
    {
        $kategori = $this->kategoriModel->find($id);

        if (!$kategori) {
            writeLog('Gagal Hapus Kategori', "ID $id tidak ditemukan");
            return redirect()->to('kategori')->with('error', 'Data tidak ditemukan');
        }

        $this->kategoriModel->delete($id);

        writeLog('Menghapus Kategori', 'Data: ' . json_encode($kategori));

        return redirect()->to('kategori')->with('success', 'Kategori berhasil dihapus');
    }
}