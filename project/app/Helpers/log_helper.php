<?php

use App\Models\M_log;

if (!function_exists('writeLog')) {

    /**
     *
     * @param string $aktivitas
     * @param string|null $keterangan
     */
    function writeLog(string $aktivitas, ?string $keterangan = null)
    {
        $session = session();
        $userId  = $session->get('id_user') ?? null;

        $logModel = new M_log();

        $logModel->insert([
            'id_user'    => $userId,
            'aktivitas'  => $aktivitas,
            'keterangan' => $keterangan,
            'ip_address' => service('request')->getIPAddress(),
            'user_agent' => service('request')->getUserAgent()->getAgentString()
        ]);
    }
}