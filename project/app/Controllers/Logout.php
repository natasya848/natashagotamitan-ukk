<?php

namespace App\Controllers;

class Logout extends BaseController
{
    public function index()
    {
        $session = session();
        $idUser = $session->get('id_user');
        $namaUser = $session->get('nama');
        
        if ($idUser) {
            writeLog('Logout', "Pengguna $namaUser (ID: $idUser) melakukan logout");
        }

        session()->destroy();

        return redirect()->to('/');
    }
}