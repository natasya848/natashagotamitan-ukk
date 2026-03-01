<?php

namespace App\Controllers;

use App\Models\M_user;

class User extends BaseController
{
    public function index()
    {
        $role = session()->get('role');
        if (!in_array($role, ['Admin'])) {
            writeLog('Percobaan akses halaman User ditolak', "Role saat ini: $role");
            return redirect()->to('/')->with('error', 'Anda tidak memiliki akses ke halaman ini.');
        }

        $model = new M_user();
        $data = [
            'title' => 'Data User',
            'user'  => $model->orderBy('id_user', 'DESC')->findAll(),
        ];

        writeLog('Mengunjungi halaman daftar user');

        echo view('header');
        echo view('menu');
        echo view('user/v_user', $data); 
        echo view('footer');
    }

    public function tambah()
    {
        writeLog('Mengunjungi halaman tambah user');

        $data = [
            'title' => 'Tambah User',
        ];

        echo view('header');
        echo view('menu');
        echo view('user/tambah_user', $data); 
        echo view('footer');
    }

   public function simpan()
    {
        $userModel = new \App\Models\M_user();

        $userData = [
            'nama'         => $this->request->getPost('nama'),
            'email'        => $this->request->getPost('email'),
            'password'     => md5($this->request->getPost('password')),
            'role'         => $this->request->getPost('role'),
            'no_hp'        => $this->request->getPost('no_hp'),
            'alamat'       => $this->request->getPost('alamat_lengkap'),
            'status_aktif' => 1 
        ];

        $userModel->insert($userData);
        $id_user = $userModel->getInsertID();

        writeLog('Menambahkan user baru', "ID User: $id_user, Email: ".$userData['email']);

        return redirect()->to(base_url('user'))->with('success', 'Data disimpan');
    }

    public function edit_user($id)
    {   
        $M_user = new M_user();

        $data = [
            "password" => md5('1111') 
        ];

        $M_user->update($id, $data);

        $db = \Config\Database::connect();
        $user = $db->table('users')->where('id_user', $id)->get()->getRowArray();

        if ($user) {
            writeLog('Reset password user', "ID User: $id, Email: ".$user['email']);
        } else {
            writeLog('Gagal reset password user', "ID User tidak ditemukan: $id");
        }

        return redirect()->to('user');
    }

    public function detail($id)
    {
        $M_user = new M_user();
        $user = $M_user->getUserById($id);

        if ($user) {
            writeLog('Melihat detail user', "ID User: $id, Email: ".$user->email);
        } else {
            writeLog('Gagal melihat detail user', "ID User tidak ditemukan: $id");
            return redirect()->to(base_url('user'))->with('error', 'Data user tidak ditemukan.');
        }

        $data = [
            'title' => 'Detail User',
            'user'  => $user
        ];

        echo view('header');
        echo view('menu');
        echo view('user/detail', $data); 
        echo view('footer');
    }
}