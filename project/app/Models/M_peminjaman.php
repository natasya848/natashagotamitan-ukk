<?php 
namespace App\Models;

use CodeIgniter\Model;

class M_peminjaman extends Model
{
    protected $table = 'peminjaman';
    protected $primaryKey = 'id_peminjaman';
    protected $allowedFields = [
        'kode_peminjaman',
        'id_user',
        'tanggal_pengajuan',
        'tanggal_pinjam',
        'tanggal_rencana_kembali',
        'status',
        'disetujui_oleh',
        'tanggal_persetujuan',
        'catatan',
        'created_at',
        'updated_at',
        'deleted_at'
    ];
    protected $useTimestamps = false;
    protected $createdField  = 'created_at';
    protected $updatedField  = 'updated_at';
    protected $returnType    = 'array';

    public function getPeminjamanWithUser()
    {
        return $this->select('peminjaman.*, u.nama as nama_user, p.nama as nama_petugas')
                    ->join('users u', 'u.id_user = peminjaman.id_user', 'left')
                    ->join('users p', 'p.id_user = peminjaman.disetujui_oleh', 'left')
                    ->orderBy('peminjaman.tanggal_pengajuan', 'DESC')
                    ->findAll();
    }
}