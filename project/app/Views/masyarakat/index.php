<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="icon" type="image/png" href="<?= base_url('assets2/img/bulet.png') ?>">
    <title>Dashboard Peminjaman Powerbank</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600;700&family=Nunito:wght@400;600&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://unpkg.com/leaflet/dist/leaflet.css" />
    <script src="https://unpkg.com/leaflet/dist/leaflet.js"></script>
    <style>
        body {
            background: linear-gradient(to bottom, #AED6F1, #fff);
            font-family: 'Nunito', sans-serif;
            padding-top: 20px;
            padding-left: 20px;
            padding-right: 20px;
        }
        h1, h2, h3, h4, h5, h6 {
            font-family: 'Poppins', sans-serif;
        }
        .dashboard-card {
            background: rgba(255, 255, 255, 0.95);
            border-radius: 15px;
            box-shadow: 0 4px 15px rgba(93, 173, 226, 0.2);
            border: 1px solid #AED6F1;
            transition: transform 0.3s ease, box-shadow 0.3s ease;
        }
        .dashboard-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 8px 25px rgba(93, 173, 226, 0.3);
        }
        .card-icon {
            font-size: 3rem;
            color: #5DADE2;
        }
        .btn-primary {
            background-color: #5DADE2;
            border: none;
            border-radius: 25px;
            padding: 10px 20px;
            transition: background-color 0.3s ease;
        }
        .btn-primary:hover {
            background-color: #3498DB;
        }
        .profile-section {
            background: linear-gradient(135deg, #AED6F1, #85C1E9);
            border-radius: 15px;
            padding: 20px;
            color: white;
        }
        .booking-item {
            background: white;
            border-radius: 10px;
            padding: 15px;
            margin-bottom: 10px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }
        .status-menunggu { color: #f39c12; }
        .status-diterima { color: #27ae60; }
        .status-selesai { color: #2c3e50; }
        .status-batal { color: #e74c3c; }
        .advantages-card {
            background: rgba(255, 255, 255, 0.95);
            border-radius: 15px;
            box-shadow: 0 4px 15px rgba(93, 173, 226, 0.2);
            border: 1px solid #AED6F1;
            padding: 20px;
            text-align: center;
            height: 100%;
        }
        .advantages-icon {
            font-size: 2.5rem;
            color: #5DADE2;
            margin-bottom: 15px;
        }
        .nav-icons {
            position: fixed;
            top: 20px;
            right: 20px;
            display: flex;
            gap: 10px;
            z-index: 1000;
        }
        .nav-icon {
            background: #5DADE2;
            color: white;
            border-radius: 50%;
            width: 50px;
            height: 50px;
            display: flex;
            align-items: center;
            justify-content: center;
            text-decoration: none;
            font-size: 1.5rem;
            transition: background-color 0.3s ease;
        }
        .nav-icon:hover {
            background-color: #3498DB;
        }
        .footer-section {
            background: linear-gradient(135deg, #AED6F1, #85C1E9);
            border-top-left-radius: 25px;
            border-top-right-radius: 25px;
            color: white;
            margin-top: 60px;
        }

        .footer-section p {
            color: rgba(255,255,255,0.9);
        }
        .power-img {
            height: 150px;
            width: 100%;
            object-fit: contain;
        }

        .carousel-item {
            padding: 10px 40px;
        }

        .carousel-control-prev-icon,
        .carousel-control-next-icon {
            background-color: #5DADE2;
            border-radius: 50%;
            padding: 15px;
        }
        .dashboard-card{
            background: white;
            border-radius: 18px;
            transition: all 0.25s ease;
        }

        .dashboard-card:hover{
            transform: translateY(-4px);
            box-shadow: 0 10px 25px rgba(0,0,0,0.08);
        }

        .detail-indicator{
            pointer-events: none;
            transition: all 0.2s ease;
        }

        .dashboard-card:hover .detail-indicator{
            background: #5DADE2;
            color: white;
            transform: translateX(3px);
        }
        .offcanvas{
            width: 400px !important;
        }
        .offcanvas.custom-width {
            width: 600px;
            transition: width 0.3s ease;
        }

        .offcanvas.expand {
            width: 1000px;
        }
        .offcanvas.custom-width {
            width: 700px;
        }

        .offcanvas-wrapper {
            display: flex;
            width: 200%;
            height: 100%;
            transition: transform 0.4s ease-in-out;
        }

        .panel {
            width: 50%;
            overflow-y: auto;
        }

        .slide-left {
            transform: translateX(-50%);
        }
        .location-card {
            border-radius: 12px;
            background: #ffffff;
            transition: transform 0.3s ease, box-shadow 0.3s ease;
        }

        .location-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 15px 30px rgba(0,0,0,0.15);
        }

        #lokasi h4 {
            font-weight: 500;
        }

        #lokasi h6 {
            font-size: 0.95rem;
            color: #3498DB;
        }

        #lokasi p {
            font-size: 0.875rem;
            color: #555;
        }

        #map {
            border-radius: 12px;
        }
        .info-icon {
            background: #5DADE2;
            color: white;
            border-radius: 50%;
            width: 50px;
            height: 50px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.5rem;
            margin: 0 auto;
        }
        .info-icon:hover {
            background-color: #3498DB;
        }
    </style>
</head>
<body>
    <div class="nav-icons">
        <a href="<?= base_url('masyarakat') ?>" class="nav-icon" title="Dashboard">
            <i class="bi bi-house-door"></i>
        </a>
        <a href="<?= base_url('logout') ?>" class="nav-icon" title="Logout">
            <i class="bi bi-box-arrow-right"></i>
        </a>
    </div>

    <div class="container-fluid py-5">
        <div class="row">
            <div class="col-12 mb-4">
                <div class="profile-section text-center">
                    <h2>Selamat Datang, <?= esc($user['nama']) ?>!</h2>
                    <p class="mb-0">Silakan pilih powerbank yang tersedia untuk dipinjam.</p>
                </div>
            </div>
        </div>

        <div class="row mb-5 mt-4">

        <div class="col-md-3">
            <div class="dashboard-card text-center p-4">
                <i class="bi bi-battery-full card-icon"></i>
                <h3><?= $total_alat ?? 0 ?></h3>
                <p class="text-muted">Total Powerbank</p>
            </div>
        </div>

        <div class="col-md-3">
            <div class="dashboard-card text-center p-4">
                <i class="bi bi-check-circle card-icon"></i>
                <h3><?= $total_tersedia ?? 0 ?></h3>
                <p class="text-muted">Tersedia</p>
            </div>
        </div>

        <div class="col-md-3">
            <div class="dashboard-card text-center p-4">
                <i class="bi bi-lightning-charge card-icon"></i>
                <h3><?= $total_dipinjam ?? 0 ?></h3>
                <p class="text-muted">Sedang Dipinjam</p>
            </div>
        </div>

        <div class="col-md-3">
            <div class="dashboard-card text-center p-4">
                <i class="bi bi-clock-history card-icon"></i>
                <h3><?= $total_peminjaman_user ?? 0 ?></h3>
                <p class="text-muted">Riwayat Anda</p>
            </div>
        </div>

    </div>

    <div class="row mb-5">
        <div class="col-12 mb-3">
            <h4 class="text-center">Aksi Cepat</h4>
        </div>

        <div class="col-md-4">
            <div class="dashboard-card p-4 text-center">
                <i class="bi bi-battery-charging card-icon mb-3"></i>
                <h6>Pinjam Powerbank</h6>
                <p class="text-muted">Pilih powerbank yang tersedia sekarang.</p>
                <a href="#list-powerbank" class="btn btn-primary">Lihat Powerbank</a>
            </div>
        </div>

        <div class="col-md-4">
            <div class="dashboard-card p-4 text-center">
                <i class="bi bi-receipt card-icon mb-3"></i>
                <h6>Riwayat Peminjaman</h6>
                <p class="text-muted">Lihat aktivitas peminjaman Anda.</p>
                <a href="#riwayat" class="btn btn-primary">Lihat Riwayat</a>
            </div>
        </div>

        <div class="col-md-4">
            <div class="dashboard-card p-4 text-center">
                <i class="bi bi-info-circle card-icon mb-3"></i>
                <h6>Tips Penggunaan</h6>
                <p class="text-muted">Panduan penggunaan powerbank yang aman.</p>
                <a href="#tips" class="btn btn-primary">Lihat Tips</a>
            </div>
        </div>
    </div>

    <div class="row" id="list-powerbank">
        <div class="col-12 mb-3">
            <h4>Daftar Powerbank Tersedia</h4>
        </div>

        <?php if (!empty($powerbank)): ?>

        <div id="powerbankCarousel" class="carousel slide" data-bs-ride="carousel">
            <div class="carousel-inner">

                <?php 
                $chunks = array_chunk($powerbank, 4);
                foreach ($chunks as $index => $group): 
                ?>
                    <div class="carousel-item <?= $index == 0 ? 'active' : '' ?>">
                        <div class="row">

                            <?php foreach($group as $pb): ?>
                            <div class="col-lg-3 col-md-6 mb-4">
                                <div class="dashboard-card p-3 text-center h-100">

                                    <?php if ($pb['foto']): ?>
                                        <img src="<?= base_url('uploads/alat/'.$pb['foto']) ?>" class="power-img mb-3">
                                    <?php else: ?>
                                        <img src="<?= base_url('assets/no-image.png') ?>" class="power-img mb-3">
                                    <?php endif; ?>

                                    <h6><?= esc($pb['nama_alat']) ?></h6>
                                    <small class="text-muted"><?= esc($pb['nama_kategori']) ?></small>
                                    <br><br>

                                    <span class="badge bg-info mb-2">
                                        <?= esc($pb['kapasitas']) ?>
                                    </span>
                                    <br>

                                    <!-- tampilkan stok -->
                                    <span class="badge bg-secondary mb-2">
                                        Stok: <?= esc($pb['stok']) ?>
                                    </span>
                                    <br>

                                    <!-- tampilkan status sesuai stok -->
                                    <?php if ($pb['stok'] == 0): ?>
                                        <span class="badge bg-danger text-white mb-3">Stok Habis</span>
                                    <?php else: ?>
                                        <span class="badge bg-success text-white mb-3">Tersedia</span>
                                    <?php endif; ?>

                                    <!-- tombol pinjam, disable kalau stok habis -->
                                    <a href="<?= base_url('masyarakat/pinjam/'.$pb['id_alat']) ?>"
                                    class="btn btn-primary w-100 rounded-pill <?= $pb['stok'] == 0 ? 'disabled' : '' ?>">
                                        <i class="bi bi-lightning-charge"></i> Pinjam
                                    </a>

                                </div>
                            </div>
                        <?php endforeach; ?>

                        </div>
                    </div>
                <?php endforeach; ?>

            </div>
            <button class="carousel-control-prev" type="button" data-bs-target="#powerbankCarousel" data-bs-slide="prev">
                <span class="carousel-control-prev-icon"></span>
            </button>

            <button class="carousel-control-next" type="button" data-bs-target="#powerbankCarousel" data-bs-slide="next">
                <span class="carousel-control-next-icon"></span>
            </button>
        </div>

        <?php else: ?>
            <div class="col-12">
                <div class="alert alert-warning text-center">
                    Tidak ada powerbank tersedia saat ini.
                </div>
            </div>
        <?php endif; ?>
    </div>

    <div class="row mt-5" id="riwayat">
        <div class="col-12">
            <h4 class="mb-4">Riwayat Peminjaman</h4>

            <?php if (!empty($riwayat)): ?>
                <?php foreach($riwayat as $r): ?>

                    <?php
                        switch($r['status']){
                            case 'menunggu':
                                $badge = 'bg-warning text-dark';
                                break;
                            case 'disetujui':
                                $badge = 'bg-success';
                                break;
                            case 'ditolak':
                                $badge = 'bg-danger';
                                break;
                            case 'selesai':
                                $badge = 'bg-primary';
                                break;
                            default:
                                $badge = 'bg-secondary';
                        }
                    ?>

                    <div class="dashboard-card p-3 mb-3 shadow-sm"
                        data-bs-toggle="offcanvas"
                        data-bs-target="#detail<?= $r['id_peminjaman'] ?>"
                        style="cursor:pointer;">

                        <div class="d-flex justify-content-between align-items-center">
                            <div>
                                <strong><?= esc($r['nama_alat']) ?></strong><br>
                                <small><?= esc($r['kapasitas']) ?></small><br>
                                <small class="text-muted">
                                    <?= date('d-m-Y', strtotime($r['tanggal_pinjam'])) ?>
                                </small>
                            </div>
                            <div class="text-end">
                                <span class="badge <?= $badge ?> mb-2 d-block">
                                    <?= ucfirst($r['status']) ?>
                                </span>
                                <button type="button"
                                        class="btn btn-light rounded-circle shadow-sm detail-indicator"
                                        style="width:40px;height:40px;"
                                        tabindex="-1">

                                    <i class="bi bi-chevron-right"></i>
                                </button>
                            </div>
                        </div>
                    </div>

                    <div class="offcanvas offcanvas-end custom-width"
                    tabindex="-1"
                    id="detail<?= $r['id_peminjaman'] ?>">

                        <div class="offcanvas-header">
                            <h5>Detail Peminjaman</h5>
                            <button type="button" class="btn-close" data-bs-dismiss="offcanvas"></button>
                        </div>

                        <div class="offcanvas-body p-0">

    <div class="offcanvas-wrapper"
         id="wrapper<?= $r['id_peminjaman'] ?>">

        <div class="panel detail-panel p-4"
             id="detailSection<?= $r['id_peminjaman'] ?>">

            <table class="table table-bordered">
                <tr>
                    <th>Kode</th>
                    <td><?= esc($r['kode_peminjaman']) ?></td>
                </tr>
                <tr>
                    <th>Jumlah</th>
                    <td><?= esc($r['jumlah']) ?></td>
                </tr>
                <tr>
                    <th>Tanggal Pinjam</th>
                    <td><?= date('d-m-Y', strtotime($r['tanggal_pinjam'])) ?></td>
                </tr>
                <tr>
                    <th>Rencana Kembali</th>
                    <td><?= date('d-m-Y', strtotime($r['tanggal_rencana_kembali'])) ?></td>
                </tr>
                <tr>
                    <th>Status</th>
                    <td>
                        <span class="badge <?= $badge ?>">
                            <?= ucfirst($r['status']) ?>
                        </span>
                    </td>
                </tr>
            </table>

            <hr>

            <div class="card p-3 bg-light border-0">
                <strong><?= esc($r['nama_alat']) ?></strong><br>
                <small>Kapasitas: <?= esc($r['kapasitas']) ?></small>
            </div>

            <?php if($r['status'] == 'disetujui'): ?>
                <div class="mt-4">
                    <button type="button"
        class="btn btn-primary w-100"
        onclick="slideForm(<?= $r['id_peminjaman'] ?>)">
    Kembalikan Alat
</button>
                </div>
            <?php endif; ?>

        </div>

<?php if($r['status'] == 'disetujui'): ?>
        <div class="panel form-panel p-4 bg-light"
             id="formSection<?= $r['id_peminjaman'] ?>">

            <h6>Form Pengembalian</h6>
            <hr>

            <form action="<?= base_url('masyarakat/simpan') ?>" method="post">
                <?= csrf_field() ?>
                <input type="hidden" name="id_peminjaman" value="<?= $r['id_peminjaman'] ?>">

                <div class="mb-3">
                    <label>Tanggal Kembali</label>
                    <input type="datetime-local"
                           name="tanggal_kembali"
                           class="form-control"
                           value="<?= date('Y-m-d\TH:i') ?>"
                           required>
                </div>

                <div class="mb-3">
                    <label>Kondisi</label>
                    <select name="kondisi_saat_kembali" class="form-control" required>
                        <option value="">-- Pilih --</option>
                        <option value="Baik">Baik</option>
                        <option value="Rusak Ringan">Rusak Ringan</option>
                        <option value="Rusak Berat">Rusak Berat</option>
                    </select>
                </div>

                <div class="mb-3">
                    <label>Catatan</label>
                    <textarea name="catatan" class="form-control"></textarea>
                </div>

                <button type="submit" class="btn btn-primary w-100">
                    Kirim
                </button>
            </form>

        </div>
        <?php endif; ?>
    </div>
</div>
            </div> <!-- end d-flex -->
        </div> <!-- end offcanvas-body -->
    </div> <!-- end offcanvas -->

<?php endforeach; ?>
<?php else: ?>
    <div class="alert alert-info">
        Belum ada riwayat peminjaman.
    </div>
<?php endif; ?>

        </div> <!-- end col-12 -->
    </div> <!-- end row -->


   <div class="row mt-5" id="lokasi">
    <div class="col-12 mb-4 text-center">
        <h4 class="mb-0">Lokasi Pengambilan Powerbank</h4>
        <p class="text-muted">Informasi lengkap lokasi dan kontak admin</p>
    </div>

    <div class="col-12 mb-3">
        <div class="card shadow-lg p-4 h-100 location-card">
            <div class="row text-center">

                <!-- Alamat -->
                <div class="col-md-4 mb-3">
                    <div class="info-icon mx-auto mb-2">
                        <i class="bi bi-geo-alt-fill"></i>
                    </div>
                    <h6 class="fw-bold mb-1">Alamat</h6>
                    <p class="mb-0">
                        Gedung Serbaguna Lantai 1<br>
                        Jl. Contoh No. 123<br>
                        Kota Batam
                    </p>
                </div>

                <!-- Nomor Kontak -->
                <div class="col-md-4 mb-3">
                    <div class="info-icon mx-auto mb-2">
                        <i class="bi bi-telephone-fill"></i>
                    </div>
                    <h6 class="fw-bold mb-1">Nomor Kontak</h6>
                    <p class="mb-0">+62 812-3456-7890</p>
                </div>

                <!-- Jam Operasional -->
                <div class="col-md-4 mb-3">
                    <div class="info-icon mx-auto mb-2">
                        <i class="bi bi-clock-fill"></i>
                    </div>
                    <h6 class="fw-bold mb-1">Jam Operasional</h6>
                    <p class="mb-0">
                        Senin - Jumat: 08.00 - 22.00<br>
                        Sabtu - Minggu: 09.00 - 23.00<br>
                        Tanggal Merah: Tutup
                    </p>
                </div>
            </div>

            <!-- Map -->
            <div class="mt-4">
                <div id="map" style="height:350px; width:100%; border-radius:8px;"></div>
            </div>
        </div>
    </div>
</div>

    <div class="row mt-5" id="tips">
    <div class="col-12">
        <h4 class="mb-4 text-center">Tips Penggunaan Powerbank</h4>
    </div>

    <div class="col-md-4">
        <div class="advantages-card">
            <i class="bi bi-shield-check advantages-icon"></i>
            <h6>Gunakan Kabel Asli</h6>
            <p class="text-muted">Gunakan kabel yang sesuai agar pengisian lebih aman dan stabil.</p>
        </div>
    </div>

    <div class="col-md-4">
        <div class="advantages-card">
            <i class="bi bi-clock advantages-icon"></i>
            <h6>Jangan Terlalu Lama</h6>
            <p class="text-muted">Kembalikan sesuai waktu agar pengguna lain dapat meminjam.</p>
        </div>
    </div>

    <div class="col-md-4">
        <div class="advantages-card">
            <i class="bi bi-battery-half advantages-icon"></i>
            <h6>Isi Ulang Sebelum Kembali</h6>
            <p class="text-muted">Pastikan daya minimal 50% sebelum dikembalikan.</p>
        </div>
    </div>
</div>

    <footer class="footer-section mt-5">
        <div class="container text-center py-4">
            <h6 class="mb-2">Sistem Peminjaman Powerbank</h6>
            <p class="mb-1 small">
                Gunakan fasilitas dengan bijak dan kembalikan tepat waktu.
            </p>
            <p class="mb-0 small text-muted">
                © <?= date('Y') ?> All Rights Reserved
            </p>
        </div>
    </footer>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        function slideForm(id){
            const wrapper = document.getElementById('wrapper'+id);
            wrapper.classList.add('slide-left');
        }
        var map = L.map('map').setView([-6.200000, 106.816666], 15);

        L.tileLayer('https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png', {
            attribution: '&copy; OpenStreetMap contributors'
        }).addTo(map);

        L.marker([-6.200000, 106.816666])
            .addTo(map)
            .bindPopup('Lokasi Pengambilan Powerbank')
            .openPopup();
    </script>
</body>
</html>
