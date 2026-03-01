<?php
namespace App\Models;

use CodeIgniter\Model;

class M_alat extends Model
{
    protected $table = 'alat';
    protected $primaryKey = 'id_alat';
    protected $allowedFields = [
        'kode_alat', 'nama_alat', 'id_kategori', 'kapasitas', 'foto', 'stok',
        'kondisi', 'status', 'lokasi', 'created_at', 'updated_at'
    ];
    protected $useTimestamps = true;
    protected $createdField  = 'created_at';
    protected $updatedField  = 'updated_at';

    public function getAlatByKategori($id_kategori)
    {
        return $this->where('id_kategori', $id_kategori)
                    ->findAll();
    }

    public function isAvailable($id_alat)
    {
        $alat = $this->find($id_alat);
        if ($alat && $alat['status'] === 'tersedia') {
            return true;
        }
        return false;
    }

    public function getPowerbankTersedia()
    {
        return $this->db->table('alat')
            ->select('alat.*, kategori.nama_kategori')
            ->join('kategori', 'kategori.id_kategori = alat.id_kategori')
            ->where('alat.kondisi', 'Baik')
            ->where('alat.status', 'tersedia')
            ->where('alat.deleted_at', null)
            ->get()
            ->getResultArray();
    }
}