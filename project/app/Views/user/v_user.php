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
                    <a href="<?= base_url('user/tambah') ?>" class="btn btn-primary">
                    <i class="fa-solid fa-plus"></i> Tambah
                    </a>

                    <div class="d-flex align-items-center">
                    <label for="filterRole" class="me-2 mb-0">Filter:</label>
                    <select id="filterRole" class="form-control" style="width: 180px;">
                        <option value="">- Semua Role -</option>
                        <option value="Petugas">Petugas</option>
                        <option value="Peminjam">Peminjam</option>
                        <option value="Admin">Admin</option>
                    </select>
                    </div>
                </div>
            </div>

           <div class="card-body">
                <div class="table-responsive">
                    <table class="table table-striped" id="table-user">
                        <thead>
                            <tr>
                                <th>No</th>
                                <th>Nama</th>
                                <th>Email</th>
                                <th>Nomor</th>
                                <th>Role</th>
                                <th>Alamat</th>
                                <th>Aksi</th>
                            </tr>
                        </thead>
                        <tbody>
                            <?php $no=1; foreach ($user as $row): ?>
                                <tr>
                                    <td><?= $no++ ?></td>
                                    <td>
                                        <?= $row['nama'] ?>
                                    </td>
                                    <td><?= $row['email'] ?></td>
                                    <td><?= $row['no_hp'] ?></td>
                                    <td>
                                        <?php if ($row['role'] === 'Peminjam'): ?>
                                            <span class="badge bg-success">Peminjam</span>
                                        <?php elseif (in_array($row['role'], ['Admin'])): ?> 
                                            <span class="badge bg-warning">Admin</span>
                                        <?php elseif ($row['role'] === 'Petugas'): ?>
                                            <span class="badge bg-primary">Petugas</span>
                                        <?php endif; ?>
                                    </td>
                                    <td><?= $row['alamat'] ?></td>
                                    <td>
                                        <div class="btn-group">
                                            <button type="button" class="btn btn-sm btn-secondary dropdown-toggle" data-bs-toggle="dropdown" aria-expanded="false">
                                                <i class="fa fa-cog"></i>
                                            </button>
                                            <ul class="dropdown-menu">
                                                <li>
                                                    <a class="dropdown-item text-info" href="<?= base_url('user/detail/' . $row['id_user']) ?>">
                                                        <i class="fa-solid fa-info me-1"></i> Detail
                                                    </a>
                                                </li>
                                                <li>
                                                    <a class="dropdown-item text-warning" href="<?= base_url('user/edit/' . $row['id_user']) ?>">
                                                        <i class="fa fa-key me-1"></i> Reset Password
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
    var table = $('#table-user').DataTable();

    $('#filterRole').on('change', function() {
        var value = $(this).val();
        if (value) {
            table.column(4).search(value).draw();
        } else {
            table.column(4).search('').draw();
        }
    });
});
</script>
