<div class="page-heading">
    <h3><?= $title ?></h3>
</div>

<div class="page-content">
    <section class="row">
        
        <!-- Laporan Peminjaman -->
        <div class="col-md-6 col-12">
            <div class="card shadow-sm">
                <div class="card-body">
                    <h5 class="card-title mb-3">
                        <i class="bi bi-box-arrow-up-right me-2 text-primary"></i>
                        Laporan Peminjaman
                    </h5>

                    <div class="d-grid gap-2">
                        <a href="<?= base_url('laporan/peminjaman') ?>" class="btn btn-outline-primary">
                            <i class="bi bi-table me-1"></i> Lihat Tabel
                        </a>

                        <div class="d-flex gap-2">
                            <a href="<?= base_url('laporan/peminjaman/pdf') ?>" class="btn btn-danger w-50">
                                <i class="bi bi-file-earmark-pdf-fill me-1"></i> Export PDF
                            </a>

                            <a href="<?= base_url('laporan/peminjaman/excel') ?>" class="btn btn-success w-50">
                                <i class="bi bi-file-earmark-excel-fill me-1"></i> Export Excel
                            </a>
                        </div>
                    </div>

                </div>
            </div>
        </div>

        <!-- Laporan Pengembalian -->
        <div class="col-md-6 col-12">
            <div class="card shadow-sm">
                <div class="card-body">
                    <h5 class="card-title mb-3">
                        <i class="bi bi-box-arrow-in-left me-2 text-success"></i>
                        Laporan Pengembalian
                    </h5>

                    <div class="d-grid gap-2">
                        <a href="<?= base_url('laporan/pengembalian') ?>" class="btn btn-outline-success">
                            <i class="bi bi-table me-1"></i> Lihat Tabel
                        </a>

                        <div class="d-flex gap-2">
                            <a href="<?= base_url('laporan/pengembalian/pdf') ?>" class="btn btn-danger w-50">
                                <i class="bi bi-file-earmark-pdf-fill me-1"></i> Export PDF
                            </a>

                            <a href="<?= base_url('laporan/pengembalian/excel') ?>" class="btn btn-success w-50">
                                <i class="bi bi-file-earmark-excel-fill me-1"></i> Export Excel
                            </a>
                        </div>
                    </div>

                </div>
            </div>
        </div>

    </section>
</div>