<?php

namespace App\Controllers;

use App\Models\M_user;
use App\Models\M_Alat;
use App\Models\M_peminjaman;

class Admin extends BaseController
{
    protected $M_user;
    protected $M_peminjaman;
    protected $M_alat;

    public function __construct()
    {
        $this->M_user = new M_user();
        $this->M_peminjaman = new M_peminjaman();
        $this->M_alat       = new M_Alat();
    }

    public function index()
    {
        $role = session()->get('role');

        if (!in_array($role, ['Admin', 'Petugas'])) {
            return redirect()->to('/')->with('error', 'Anda tidak memiliki akses ke halaman ini.');
        }

        $data = [
            'role'            => $role,
            'total_users'     => $this->M_user->countAll(),
            'total_alat'      => $this->M_alat->countAll(),
            'total_pinjam'    => $this->M_peminjaman->where('status', 'disetujui')->countAllResults(),
            'total_menunggu'  => $this->M_peminjaman->where('status', 'menunggu')->countAllResults(),
        ];

        writeLog('Mengunjungi Halaman Dashboard');

        echo view('header');
        echo view('menu');
        echo view('dashadmin', $data);
        echo view('footer');
    }
}
