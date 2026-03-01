<div id="main-content">
	<div class="page-heading">
		<div class="page-title">
			<div class="row">
				<div class="col-12 col-md-6 order-md-1 order-last">
					<h3><?=$title?></h3>
					<p class="text-subtitle text-muted">Anda dapat melihat <?=$title?> di bawah</p>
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
                    <a href="<?= base_url('alat/tambah') ?>" class="btn btn-primary">
                        <i class="fa-solid fa-plus"></i> Tambah
                    </a>
                </div>
            </div>

           <div class="card-body">
                <div class="table-responsive">
                    <table class="table table-striped" id="table-alat">
                        <thead>
                            <tr>
                                <th>No</th>
                                <th>Foto</th>
                                <th>Kode Alat</th>
                                <th>Nama Alat</th>
                                <th>Kategori</th>
                                <th>Stok</th>
                                <th>Kapasitas</th>
                                <th>Kondisi</th>
                                <th>Status</th>
                                <th>Lokasi</th>
                                <th>Aksi</th>
                            </tr>
                        </thead>
                        <tbody>
                            <?php $no=1; foreach($alat as $a): ?>
                            <tr>
                                <td><?= $no++ ?></td>
                                <td>
                                    <?php if ($a['foto']) : ?>
                                        <img src="<?= base_url('uploads/alat/'.$a['foto']) ?>" width="70">
                                    <?php else : ?>
                                        -
                                    <?php endif; ?>
                                </td>
                                <td><?= esc($a['kode_alat']) ?></td>
                                <td><?= esc($a['nama_alat']) ?></td>
                                <td><?= esc($a['nama_kategori']) ?></td>
                                <td>
                                    <?= esc($a['stok']) ?>
                                </td>
                                <td><?= esc($a['kapasitas']) ?></td>
                               <td>
                                    <?php
                                    $kondisi = $a['kondisi'];
                                    switch($kondisi){
                                        case 'Baik':
                                            echo '<span class="badge bg-success">Baik</span>';
                                            break;
                                        case 'Rusak':
                                            echo '<span class="badge bg-danger">Rusak</span>';
                                            break;
                                        case 'Maintenance':
                                        case 'Perlu Servis':
                                            echo '<span class="badge bg-warning text-dark">' . $kondisi . '</span>';
                                            break;
                                        default:
                                            echo '<span class="badge bg-secondary">' . $kondisi . '</span>';
                                            break;
                                    }
                                    ?>
                                </td>
                               <td>
                                    <?php
                                    if ($a['stok'] == 0) {
                                        echo '<span class="badge bg-danger">Stok Habis</span>';
                                    } else {
                                        switch($a['status']){
                                            case 'tersedia':
                                                echo '<span class="badge bg-success">Tersedia</span>';
                                                break;
                                            case 'dipinjam':
                                                echo '<span class="badge bg-primary">Dipinjam</span>';
                                                break;
                                            default:
                                                echo '<span class="badge bg-secondary">' . $a['status'] . '</span>';
                                                break;
                                        }
                                    }
                                    ?>
                                </td>
                                <td><?= esc($a['lokasi']) ?></td>
                                <td>
                                    <div class="btn-group">
                                        <button type="button" class="btn btn-sm btn-secondary dropdown-toggle" data-bs-toggle="dropdown" aria-expanded="false">
                                            <i class="fa fa-cog"></i>
                                        </button>
                                        <ul class="dropdown-menu">
                                            <li>
                                                <a class="dropdown-item text-warning" href="<?= base_url('alat/edit/' . $a['id_alat']) ?>">
                                                    <i class="fa fa-key me-1"></i> Edit
                                                </a>
                                            </li>
                                            <li>
                                                <a class="dropdown-item text-danger" href="<?= base_url('alat/hapus/' . $a['id_alat']) ?>" onclick="return confirm('Apakah yakin ingin menghapus?')">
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
        $('#table-alat').DataTable();
    });
</script>