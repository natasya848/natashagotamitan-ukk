<div id="main-content">
    <div class="page-heading">
        <div class="page-title">
            <div class="row">
                <div class="col-12 col-md-6 order-md-1 order-last">
                    <h3><?=$title?></h3>
                    <p class="text-subtitle text-muted">Daftar semua peminjaman</p>
                </div>
                <div class="col-12 col-md-6 order-md-2 order-first">
                    <nav aria-label="breadcrumb" class="breadcrumb-header float-start float-lg-end">
                        <ol class="breadcrumb">
                            <li class="breadcrumb-item"><a href="<?=base_url('admin')?>">Dashboard</a></li>
                            <li class="breadcrumb-item active" aria-current="page"><?=$title?></li>
                        </ol>
                    </nav>
                </div>
            </div>
        </div>

        <?php if (session()->getFlashdata('error')) : ?>
            <div class="alert alert-danger alert-dismissible show fade">
                <?= session()->getFlashdata('error') ?>
                <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
            </div>
        <?php endif; ?>

        <?php if (session()->getFlashdata('success')) : ?>
            <div class="alert alert-success alert-dismissible show fade">
                <?= session()->getFlashdata('success') ?>
                <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
            </div>
        <?php endif; ?>

        <section class="section">
            <div class="card">
                <div class="card-header">
                    <div class="d-flex align-items-center justify-content-between">
                        <a href="<?= base_url('peminjaman/tambah') ?>" class="btn btn-primary">
                            <i class="fa-solid fa-plus"></i> Tambah Peminjaman
                        </a>
                    </div>
                </div>

                <div class="card-body">
                    <div class="table-responsive">
                        <table class="table table-striped" id="table-peminjaman">
                            <thead>
                                <tr>
                                    <th>No</th>
                                    <th>Kode Peminjaman</th>
                                    <th>Peminjam</th>
                                    <th>Tanggal Pinjam</th>
                                    <th>Tanggal Rencana Kembali</th>
                                    <th>Status</th>
                                    <th>Disetujui Oleh</th>
                                    <th>Aksi</th>
                                </tr>
                            </thead>
                            <tbody>
                                <?php $no=1; foreach($peminjaman as $p): ?>
                                <tr>
                                    <td><?= $no++ ?></td>
                                    <td><?= esc($p['kode_peminjaman']) ?></td>
                                    <td><?= esc($p['nama_user']) ?></td>
                                    <td><?= date('d-m-Y', strtotime($p['tanggal_pinjam'])) ?></td>
                                    <td><?= date('d-m-Y', strtotime($p['tanggal_rencana_kembali'])) ?></td>
                                    <td>
                                        <?php
                                        $status = $p['status'];
                                        switch($status){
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
                                                echo '<span class="badge bg-secondary">Selesai</span>';
                                                break;
                                            default:
                                                echo '<span class="badge bg-secondary">' . $status . '</span>';
                                        }
                                        ?>
                                    </td>
                                    <td><?= esc($p['nama_petugas'] ?? '-') ?></td>
                                    <td>
                                        <div class="btn-group">
                                            <button type="button" class="btn btn-sm btn-secondary dropdown-toggle" data-bs-toggle="dropdown" aria-expanded="false">
                                                <i class="fa fa-cog"></i>
                                            </button>
                                            <ul class="dropdown-menu">
                                                <li>
                                                    <a class="dropdown-item text-primary" href="<?= base_url('peminjaman/detail/' . $p['id_peminjaman']) ?>">
                                                        <i class="fa fa-eye me-1"></i> Detail
                                                    </a>
                                                </li>

                                                <?php if($p['status']=='menunggu' && $role == 'Petugas'): ?>
                                                    <li>
                                                        <a class="dropdown-item text-success" href="<?= base_url('peminjaman/setuju/' . $p['id_peminjaman']) ?>" onclick="return confirm('Setujui peminjaman ini?')">
                                                            <i class="fa fa-check me-1"></i> Setujui
                                                        </a>
                                                    </li>
                                                    <li>
                                                        <a class="dropdown-item text-danger" href="<?= base_url('peminjaman/tolak/' . $p['id_peminjaman']) ?>" onclick="return confirm('Tolak peminjaman ini?')">
                                                            <i class="fa fa-times me-1"></i> Tolak
                                                        </a>
                                                    </li>
                                                <?php endif; ?>

                                                <?php if($p['status']=='disetujui' && $role == 'Petugas'): ?>
                                                    <li>
                                                        <a class="dropdown-item text-success"
                                                        href="<?= base_url('peminjaman/selesai/' . $p['id_peminjaman']) ?>"
                                                        onclick="return confirm('Selesaikan dan kembalikan alat?')">
                                                            <i class="fa fa-check-circle me-1"></i> Selesaikan
                                                        </a>
                                                    </li>
                                                <?php endif; ?>

                                                <li>
                                                    <a class="dropdown-item text-warning" href="<?= base_url('peminjaman/edit/' . $p['id_peminjaman']) ?>">
                                                        <i class="fa fa-edit me-1"></i> Edit
                                                    </a>
                                                </li>
                                                <li>
                                                    <a class="dropdown-item text-danger" href="<?= base_url('peminjaman/hapus/' . $p['id_peminjaman']) ?>" onclick="return confirm('Hapus peminjaman ini?')">
                                                        <i class="fa fa-trash me-1"></i> Hapus
                                                    </a>
                                                </li>
                                            </ul>
                                        </div>
                                    </td>
                                </tr>
                                <?php endforeach; ?>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>

<script>
$(document).ready(function() {
    $('#table-peminjaman').DataTable();
});
</script>