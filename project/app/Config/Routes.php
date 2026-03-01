<?php

use CodeIgniter\Router\RouteCollection;

/**
 * @var RouteCollection $routes
 */
$routes->get('/', 'Login::index');
$routes->get('/admin', 'Admin::index');
$routes->get('/log', 'Log::index');
$routes->get('/login', 'Login::index');
$routes->post('/login/aksi_login', 'Login::aksi_login'); 
$routes->get('/logout', 'Logout::index');

$routes->get('/user', 'User::index');
$routes->get('/user/edit/(:num)', 'User::edit_user/$1');
$routes->get('/user/edit_petugas/(:num)', 'User::edit_petugas/$1');
$routes->post('/user/update_petugas/(:num)', 'User::update_petugas/$1');
$routes->get('/user/tambah', 'User::tambah');
$routes->post('/user/simpan', 'User::simpan');
$routes->get('/user/detail/(:num)', 'User::detail/$1');

$routes->group('alat', function($routes) {
    $routes->get('/', 'alat::index');
    $routes->get('tambah', 'alat::tambah');
    $routes->post('simpan', 'alat::simpan');
    $routes->get('edit/(:num)', 'alat::edit/$1');
    $routes->post('update/(:num)', 'alat::update/$1');
    $routes->get('hapus/(:num)', 'alat::hapus/$1');
});

$routes->group('kategori', function($routes) {
    $routes->get('/', 'kategori::index');
    $routes->get('tambah', 'kategori::tambah');
    $routes->post('simpan', 'kategori::simpan');
    $routes->get('edit/(:num)', 'kategori::edit/$1');
    $routes->post('update/(:num)', 'kategori::update/$1');
    $routes->get('hapus/(:num)', 'kategori::hapus/$1');
});

$routes->group('jadwal_slot', function($routes) {
    $routes->get('/', 'Jadwal_slot::index');                      
    $routes->get('tambah', 'Jadwal_slot::tambah');                
    $routes->post('simpan', 'Jadwal_slot::simpan');               
    $routes->get('edit/(:num)', 'Jadwal_slot::edit/$1');          
    $routes->post('update/(:num)', 'Jadwal_slot::update/$1');     
    $routes->get('hapus/(:num)', 'Jadwal_slot::hapus/$1');        
    $routes->get('getLayananDetail/(:num)', 'Jadwal_slot::getLayananDetail/$1'); 
});

$routes->group('peminjaman', function($routes) {
    $routes->get('/', 'Peminjaman::index');
    $routes->get('tambah', 'Peminjaman::tambah');
    $routes->post('simpan', 'Peminjaman::simpan');
    $routes->get('edit/(:num)', 'Peminjaman::edit/$1');
    $routes->post('update/(:num)', 'Peminjaman::update/$1');
    $routes->get('hapus/(:num)', 'Peminjaman::hapus/$1');
    $routes->get('setuju/(:num)', 'Peminjaman::setuju/$1');
    $routes->get('tolak/(:num)', 'Peminjaman::tolak/$1');
    $routes->get('selesai/(:num)', 'Peminjaman::selesai/$1');
    $routes->get('detail/(:num)', 'Peminjaman::detail/$1');
});
$routes->group('laporan', function($routes) {
    $routes->get('/', 'Laporan::index');
    $routes->get('peminjaman', 'Laporan::peminjaman');           
    $routes->get('peminjaman/pdf', 'Laporan::peminjaman/pdf');   
    $routes->get('peminjaman/excel', 'Laporan::peminjaman/excel');
    $routes->get('pengembalian', 'Laporan::pengembalian');         
    $routes->get('pengembalian/pdf', 'Laporan::pengembalian/pdf');    
    $routes->get('pengembalian/excel', 'Laporan::pengembalian/excel');
});

$routes->group('pengembalian', function($routes) {
    $routes->get('/', 'Pengembalian::index');
    $routes->get('tambah', 'Pengembalian::tambah');
    $routes->post('simpan', 'Pengembalian::simpan');
    $routes->get('edit/(:num)', 'Pengembalian::edit/$1');
    $routes->post('update/(:num)', 'Pengembalian::update/$1');
    $routes->get('hapus/(:num)', 'Pengembalian::hapus/$1');
    $routes->get('detail/(:num)', 'Pengembalian::detail/$1');
    $routes->get('verifikasi/(:num)', 'Pengembalian::verifikasi/$1');
});

$routes->get('/masyarakat', 'Masyarakat::index');
$routes->get('masyarakat/pinjam/(:num)', 'Masyarakat::pinjam/$1');
$routes->post('masyarakat/simpan_pinjam', 'Masyarakat::simpan_pinjam');
$routes->post('masyarakat/simpan', 'Masyarakat::simpan_pengembalian');

$routes->get('/profil_umum', 'Profil_umum::index');
$routes->get('/profil_umum/tambah', 'Profil_umum::tambah');
$routes->post('/profil_umum/simpan', 'Profil_umum::simpan');
$routes->get('/profil_umum/edit/(:num)', 'Profil_umum::edit/$1');
$routes->post('/profil_umum/update/(:num)', 'Profil_umum::update/$1');
$routes->get('/profil_umum/hapus/(:num)', 'Profil_umum::hapus/$1');
$routes->get('/profil_umum/detail/(:num)', 'Profil_umum::detail/$1');

$routes->get('/layanan', 'layanan::index');
$routes->get('/layanan/tambah', 'layanan::tambah');
$routes->post('/layanan/simpan', 'layanan::simpan');
$routes->get('/layanan/edit/(:num)', 'layanan::edit/$1');
$routes->post('/layanan/update/(:num)', 'layanan::update/$1');
$routes->get('/layanan/hapus/(:num)', 'layanan::hapus/$1');
$routes->get('/layanan/detail/(:num)', 'layanan::detail/$1');

$routes->get('/layanan_balita', 'layanan_balita::index');
$routes->get('/layanan_balita/tambah', 'layanan_balita::tambah');
$routes->post('/layanan_balita/simpan', 'layanan_balita::simpan');
$routes->get('/layanan_balita/edit/(:num)', 'layanan_balita::edit/$1');
$routes->post('/layanan_balita/update', 'layanan_balita::update');
$routes->get('/layanan_balita/hapus/(:num)', 'layanan_balita::hapus/$1');
$routes->get('/layanan_balita/detail/(:num)', 'layanan_balita::detail/$1');

$routes->get('/layanan_ibuhamil', 'layanan_ibuhamil::index');
$routes->get('/layanan_ibuhamil/tambah', 'layanan_ibuhamil::tambah');
$routes->get('layanan/getBooking/(:num)', 'layanan::getBooking/$1');
$routes->post('/layanan_ibuhamil/simpan', 'layanan_ibuhamil::simpan');
$routes->get('/layanan_ibuhamil/edit/(:num)', 'layanan_ibuhamil::edit/$1');
$routes->post('/layanan_ibuhamil/update', 'layanan_ibuhamil::update');
$routes->get('/layanan_ibuhamil/hapus/(:num)', 'layanan_ibuhamil::hapus/$1');
$routes->get('/layanan_ibuhamil/detail/(:num)', 'layanan_ibuhamil::detail/$1');

$routes->get('/layanan_umum', 'layanan_umum::index');
$routes->get('/layanan_umum/tambah', 'layanan_umum::tambah');
$routes->post('/layanan_umum/simpan', 'layanan_umum::simpan');
$routes->get('/layanan_umum/edit/(:num)', 'layanan_umum::edit/$1');
$routes->post('/layanan_umum/update', 'layanan_umum::update');
$routes->get('/layanan_umum/hapus/(:num)', 'layanan_umum::hapus/$1');
$routes->get('/layanan_umum/detail/(:num)', 'layanan_umum::detail/$1');

$routes->get('/chatbot', 'Chatbot::index');
$routes->post('/chatbot/send_message', 'Chatbot::sendMessage');
$routes->get('/chatbot/get_history', 'Chatbot::getHistory');









