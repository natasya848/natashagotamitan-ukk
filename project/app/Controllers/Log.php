<?php

namespace App\Controllers;
use App\Models\M_log;

class Log extends BaseController
{
    protected $log;

    public function __construct()
    {
        $this->log = new M_log();
    }

    public function index()
    {
        $data = [
            'title' => 'Log Aktivitas',
            'logs'  => $this->log->orderBy('created_at', 'DESC')->findAll()
        ];

        echo view('header');
        echo view('menu');
        echo view('log_table', $data);
        echo view('footer');
    }
}