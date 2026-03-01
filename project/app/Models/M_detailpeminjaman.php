<?php 
namespace App\Models;

use CodeIgniter\Model;

class M_detailpeminjaman extends Model
{
    protected $table = 'detail_peminjaman';
    protected $primaryKey = 'id_detail';
    protected $allowedFields = [
        'id_peminjaman',
        'id_alat',
        'kondisi_saat_pinjam',
        'created_at',
        'jumlah'
    ];
    protected $useTimestamps = false;
    protected $createdField  = 'created_at';
    protected $returnType    = 'array';

    public function getDetailWithAlat($id_peminjaman)
    {
        return $this->select('detail_peminjaman.*, alat.nama_alat, alat.kapasitas, alat.kode_alat')
                    ->join('alat', 'alat.id_alat = detail_peminjaman.id_alat', 'left')
                    ->where('id_peminjaman', $id_peminjaman)
                    ->findAll();
    }
}