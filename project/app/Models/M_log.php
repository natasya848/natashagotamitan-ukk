<?php

namespace App\Models;
use CodeIgniter\Model;

class M_log extends Model
{
    protected $table = 'log_aktivitas';
    protected $primaryKey = 'id_log';
    protected $allowedFields = [
        'id_user',
        'aktivitas',
        'keterangan',
        'ip_address',
        'user_agent',
        'created_at'
    ];
    protected $useTimestamps = true;      
    protected $createdField  = 'created_at';
    protected $updatedField  = '';      
}