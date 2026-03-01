<div class="page-heading d-flex justify-content-between align-items-center">
    <h3><?= $title ?></h3>
    <a href="<?= base_url('laporan') ?>" class="btn btn-secondary">
        <i class="bi bi-arrow-left-circle me-1"></i> Kembali ke Laporan
    </a>
</div>

<div class="page-content">
    <section class="section">
        <div class="card shadow-sm">
            <div class="card-body">

                <div class="table-responsive">
                    <table class="table table-striped table-hover align-middle">
                        <thead class="table-light">
                            <tr>
                                <th width="5%">No</th>
                                <th>Kode Peminjaman</th>
                                <th>Nama Peminjam</th>
                                <th>Tanggal Kembali</th>
                                <th>Kondisi</th>
                                <th>Petugas</th>
                                <th>Status Verifikasi</th>
                                <th>Catatan</th>
                            </tr>
                        </thead>
                        <tbody>
                            <?php foreach($pengembalian as $i => $p): ?>
                            <tr>
                                <td><?= $i+1 ?></td>
                                <td>
                                    <span class="fw-bold text-primary">
                                        <?= $p['kode_peminjaman'] ?>
                                    </span>
                                </td>
                                <td><?= $p['nama_user'] ?? '-' ?></td>
                                <td><?= date('d M Y', strtotime($p['tanggal_kembali'])) ?></td>
                                <td>
                                    <span class="badge bg-info text-dark">
                                        <?= $p['kondisi_saat_kembali'] ?>
                                    </span>
                                </td>
                                <td><?= $p['petugas'] ?? '-' ?></td>
                                <td>
                                    <?php
                                        $status = $p['status_verifikasi'];
                                        $badge = 'secondary';

                                        if ($status == 'menunggu') $badge = 'warning';
                                        elseif ($status == 'diterima') $badge = 'success';
                                        elseif ($status == 'ditolak') $badge = 'danger';
                                    ?>
                                    <span class="badge bg-<?= $badge ?>">
                                        <?= ucfirst($status) ?>
                                    </span>
                                </td>
                                <td><?= $p['catatan'] ?></td>
                            </tr>
                            <?php endforeach; ?>

                            <?php if(empty($pengembalian)): ?>
                            <tr>
                                <td colspan="8" class="text-center text-muted">
                                    Tidak ada data pengembalian
                                </td>
                            </tr>
                            <?php endif; ?>
                        </tbody>
                    </table>
                </div>

            </div>
        </div>
    </section>
</div>