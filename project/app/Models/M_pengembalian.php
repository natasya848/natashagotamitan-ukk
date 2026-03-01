<?php

namespace App\Models;
use CodeIgniter\Model;

class M_pengembalian extends Model
{
    protected $table = 'pengembalian';
    protected $primaryKey = 'id_pengembalian';

    protected $allowedFields = [
        'id_peminjaman',
        'tanggal_kembali',
        'diterima_oleh',
        'kondisi_saat_kembali',
        'catatan',
        'status_verifikasi',
        'created_at'
    ];

    protected $useTimestamps = false;
    protected $returnType = 'array';

    public function getPengembalianWithPeminjaman()
    {
        return $this->db->table('pengembalian p')
            ->select('p.*, pm.kode_peminjaman, u1.nama AS nama_user, u2.nama AS petugas')
            ->join('peminjaman pm', 'p.id_peminjaman = pm.id_peminjaman')
            ->join('users u1', 'pm.id_user = u1.id_user') 
            ->join('users u2', 'p.diterima_oleh = u2.id_user', 'left') 
            ->orderBy('p.id_pengembalian', 'DESC')
            ->get()
            ->getResultArray();
    }
    public function getDetailPengembalian($id)
    {
        return $this->select('pengembalian.*, peminjaman.kode_peminjaman, peminjaman.id_user as peminjam_id, u.nama as petugas')
                    ->join('peminjaman', 'pengembalian.id_peminjaman = peminjaman.id_peminjaman')
                    ->join('users u', 'pengembalian.diterima_oleh = u.id_user', 'left')
                    ->where('pengembalian.id_pengembalian', $id)
                    ->first();
    }
}