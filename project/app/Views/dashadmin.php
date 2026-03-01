<div class="page-heading">
    <h3>Dashboard <?= $role ?></h3>
    <p class="text-subtitle text-muted">
        Selamat datang! Pantau aktivitas sistem dengan cepat dan efisien.
    </p>
</div>

<div class="page-content">
    <section class="row">

        <?php if($role == 'Admin'): ?>
        <div class="col-12 col-md-6 col-lg-3">
            <div class="card shadow-sm">
                <div class="card-body py-4 px-4">
                    <div class="d-flex align-items-center">
                        <div class="avatar avatar-xl bg-light-primary me-3">
                            <i class="bi bi-people-fill text-primary fs-3"></i>
                        </div>
                        <div>
                            <h6 class="text-muted mb-1">Total User</h6>
                            <h4 class="mb-0"><?= $total_users ?></h4>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <?php endif; ?>

        <div class="col-12 col-md-6 col-lg-3">
            <div class="card shadow-sm">
                <div class="card-body py-4 px-4">
                    <div class="d-flex align-items-center">
                        <div class="avatar avatar-xl bg-light-success me-3">
                            <i class="bi bi-tools text-success fs-3"></i>
                        </div>
                        <div>
                            <h6 class="text-muted mb-1">Total Alat</h6>
                            <h4 class="mb-0"><?= $total_alat ?></h4>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <div class="col-12 col-md-6 col-lg-3">
            <div class="card shadow-sm">
                <div class="card-body py-4 px-4">
                    <div class="d-flex align-items-center">
                        <div class="avatar avatar-xl bg-light-info me-3">
                            <i class="bi bi-box-arrow-up-right text-info fs-3"></i>
                        </div>
                        <div>
                            <h6 class="text-muted mb-1">Sedang Dipinjam</h6>
                            <h4 class="mb-0"><?= $total_pinjam ?></h4>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <div class="col-12 col-md-6 col-lg-3">
            <div class="card shadow-sm">
                <div class="card-body py-4 px-4">
                    <div class="d-flex align-items-center">
                        <div class="avatar avatar-xl bg-light-warning me-3">
                            <i class="bi bi-hourglass-split text-warning fs-3"></i>
                        </div>
                        <div>
                            <h6 class="text-muted mb-1">Menunggu Persetujuan</h6>
                            <h4 class="mb-0"><?= $total_menunggu ?></h4>
                        </div>
                    </div>
                </div>
            </div>
        </div>

    </section>


</div>