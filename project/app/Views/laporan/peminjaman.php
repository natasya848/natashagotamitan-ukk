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
                                <th>Tanggal Pinjam</th>
                                <th>Tanggal Rencana Kembali</th>
                                <th>Status</th>
                                <th>Catatan</th>
                            </tr>
                        </thead>
                        <tbody>
                            <?php foreach($peminjaman as $i => $p): ?>
                            <tr>
                                <td><?= $i+1 ?></td>
                                <td>
                                    <span class="fw-bold text-primary">
                                        <?= $p['kode_peminjaman'] ?>
                                    </span>
                                </td>
                                <td><?= $p['nama_user'] ?? '-' ?></td>
                                <td><?= date('d M Y', strtotime($p['tanggal_pinjam'])) ?></td>
                                <td><?= date('d M Y', strtotime($p['tanggal_rencana_kembali'])) ?></td>
                                <td>
                                    <?php
                                        $status = $p['status'];
                                        $badge = 'secondary';

                                        if ($status == 'menunggu') $badge = 'warning';
                                        elseif ($status == 'disetujui') $badge = 'primary';
                                        elseif ($status == 'ditolak') $badge = 'danger';
                                        elseif ($status == 'selesai') $badge = 'success';
                                    ?>
                                    <span class="badge bg-<?= $badge ?>">
                                        <?= ucfirst($status) ?>
                                    </span>
                                </td>
                                <td><?= $p['catatan'] ?></td>
                            </tr>
                            <?php endforeach; ?>

                            <?php if(empty($peminjaman)): ?>
                            <tr>
                                <td colspan="7" class="text-center text-muted">
                                    Tidak ada data peminjaman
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