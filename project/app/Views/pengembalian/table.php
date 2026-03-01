<div id="main-content">
    <div class="page-heading">
        <h3><?= $title ?></h3>
        <p class="text-subtitle text-muted">Daftar semua pengembalian alat</p>
    </div>

    <section class="section">
        <div class="card">
            <div class="card-header d-flex justify-content-between align-items-center">
                <a href="<?= base_url('pengembalian/tambah') ?>" class="btn btn-primary">
                    <i class="fa fa-plus"></i> Tambah
                </a>
            </div>
            <div class="card-body">
                <div class="table-responsive">
                    <table class="table table-striped" id="table-pengembalian">
                        <thead>
                            <tr>
                                <th>No</th>
                                <th>Kode Peminjaman</th>
                                <th>Tanggal Kembali</th>
                                <th>Diterima Oleh</th>
                                <th>Kondisi</th>
                                <th>Aksi</th>
                            </tr>
                        </thead>
                        <tbody>
                            <?php $no=1; foreach($pengembalian as $p): ?>
                            <tr>
                                <td><?= $no++ ?></td>
                                <td><?= esc($p['kode_peminjaman']) ?></td>
                                <td><?= date('d-m-Y H:i', strtotime($p['tanggal_kembali'])) ?></td>
                                <td><?= esc($p['petugas'] ?? '-') ?></td>
                                <td><?= esc($p['kondisi_saat_kembali']) ?></td>
                                <td>
                                    <div class="btn-group">
                                        <button type="button" class="btn btn-sm btn-secondary dropdown-toggle" data-bs-toggle="dropdown">
                                            <i class="fa fa-cog"></i>
                                        </button>
                                        <ul class="dropdown-menu">
                                            <li>
                                                <a class="dropdown-item text-primary" href="<?= base_url('pengembalian/detail/' . $p['id_pengembalian']) ?>">
                                                    <i class="fa fa-eye me-1"></i> Detail
                                                </a>
                                            </li>
                                            <?php if($p['status_verifikasi']=='menunggu' && $role=='Petugas'): ?>
                                            <li>
                                                <a class="dropdown-item text-success" href="<?= base_url('pengembalian/verifikasi/' . $p['id_pengembalian']) ?>" onclick="return confirm('Verifikasi pengembalian ini?')">
                                                    <i class="fa fa-check me-1"></i> Verifikasi
                                                </a>
                                            </li>
                                            <?php endif; ?>
                                            <li>
                                                <a class="dropdown-item text-warning" href="<?= base_url('pengembalian/edit/' . $p['id_pengembalian']) ?>">
                                                    <i class="fa fa-edit me-1"></i> Edit
                                                </a>
                                            </li>
                                            <li>
                                                <a class="dropdown-item text-danger" href="<?= base_url('pengembalian/hapus/' . $p['id_pengembalian']) ?>" onclick="return confirm('Hapus pengembalian ini?')">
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
    </section>
</div>

<script>
    $(document).ready(function() {
        $('#table-pengembalian').DataTable();
    });
</script>