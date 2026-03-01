<div class="container">
  <div class="card">

        <div id="main-content">
            <div class="page-heading">
                <div class="page-title">
                    <div class="row">
                        <div class="col-12 col-md-6 order-md-1 order-last">
                            <h3><?= $title ?></h3>
                            <p class="text-subtitle text-muted">
                                Detail peminjaman dengan kode <strong><?= esc($peminjaman['kode_peminjaman']) ?></strong>
                            </p>
                        </div>
                        <div class="col-12 col-md-6 order-md-2 order-first">
                            <nav aria-label="breadcrumb" class="breadcrumb-header float-start float-lg-end">
                                <ol class="breadcrumb">
                                    <li class="breadcrumb-item"><a href="<?= base_url('admin') ?>">Dashboard</a></li>
                                    <li class="breadcrumb-item"><a href="<?= base_url('peminjaman') ?>">Peminjaman</a></li>
                                    <li class="breadcrumb-item active" aria-current="page">Detail</li>
                                </ol>
                            </nav>
                        </div>
                    </div>
                </div>

                <?php if(session()->getFlashdata('success')): ?>
                    <div class="alert alert-success alert-dismissible fade show">
                        <?= session()->getFlashdata('success') ?>
                        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                    </div>
                <?php endif; ?>

                <?php if(session()->getFlashdata('error')): ?>
                    <div class="alert alert-danger alert-dismissible fade show">
                        <?= session()->getFlashdata('error') ?>
                        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                    </div>
                <?php endif; ?>

                <section class="section">
                    <div class="card">
                        <div class="card-header">
                            <h4>Informasi Peminjaman</h4>
                        </div>
                        <div class="card-body">
                            <table class="table table-bordered">
                                <tr>
                                    <th>Kode Peminjaman</th>
                                    <td><?= esc($peminjaman['kode_peminjaman']) ?></td>
                                </tr>
                                <tr>
                                    <th>Peminjam</th>
                                    <td><?= esc($peminjaman['id_user']) ?></td>
                                </tr>
                                <tr>
                                    <th>Tanggal Pinjam</th>
                                    <td><?= date('d-m-Y', strtotime($peminjaman['tanggal_pinjam'])) ?></td>
                                </tr>
                                <tr>
                                    <th>Tanggal Rencana Kembali</th>
                                    <td><?= date('d-m-Y', strtotime($peminjaman['tanggal_rencana_kembali'])) ?></td>
                                </tr>
                                <tr>
                                    <th>Status</th>
                                    <td>
                                        <?php
                                        switch($peminjaman['status']){
                                            case 'menunggu':
                                                echo '<span class="badge bg-warning text-dark">Menunggu</span>';
                                                break;
                                            case 'disetujui':
                                                echo '<span class="badge bg-success">Disetujui</span>';
                                                break;
                                            case 'ditolak':
                                                echo '<span class="badge bg-danger">Ditolak</span>';
                                                break;
                                            case 'selesai':
                                                echo '<span class="badge bg-primary">Selesai</span>';
                                                break;
                                            default:
                                                echo '<span class="badge bg-secondary">'.esc($peminjaman['status']).'</span>';
                                        }
                                        ?>
                                    </td>
                                </tr>
                                <tr>
                                    <th>Disetujui Oleh</th>
                                    <td><?= esc($peminjaman['disetujui_oleh'] ?? '-') ?></td>
                                </tr>
                                <tr>
                                    <th>Catatan</th>
                                    <td><?= nl2br(esc($peminjaman['catatan'])) ?></td>
                                </tr>
                            </table>

                            <hr>
                            <h5>Detail Alat yang Dipinjam</h5>
                            <div class="table-responsive">
                                <table class="table table-striped table-bordered">
                                    <thead>
                                        <tr>
                                            <th>No</th>
                                            <th>Nama Alat</th>
                                            <th>Kode Alat</th>
                                            <th>Kondisi Saat Pinjam</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <?php $no = 1; foreach($detail as $d): ?>
                                            <tr>
                                                <td><?= $no++ ?></td>
                                                <td><?= esc($d['nama_alat']) ?></td>
                                                <td><?= esc($d['kode_alat']) ?></td>
                                                <td><?= esc($d['kondisi_saat_pinjam']) ?></td>
                                            </tr>
                                        <?php endforeach; ?>
                                    </tbody>
                                </table>
                            </div>

                            <a href="<?= base_url('peminjaman') ?>" class="btn btn-secondary mt-3">Kembali</a>
                        </div>
                    </div>
                </section>
        </div>
    </div>
</div>

