<?php

namespace App\Models;
use CodeIgniter\Model;

class M_kategori extends Model
{
    protected $table = 'kategori';
    protected $primaryKey = 'id_kategori';
    protected $allowedFields = [
        'nama_kategori', 'deskripsi', 'created_at', 'updated_at', 'deleted_at'
    ];

    protected $useTimestamps = true; 
    protected $createdField  = 'created_at';
    protected $updatedField  = 'updated_at';
    protected $useSoftDeletes = true;
    protected $deletedField = 'deleted_at';
}