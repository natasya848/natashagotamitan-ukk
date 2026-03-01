<div id="main-content">
  <div class="page-heading">
    <div class="page-title">
      <div class="row">
        <div class="col-12 col-md-6 order-md-1 order-last">
          <h3><?=$title?></h3>
          <p class="text-subtitle text-muted">Silakan edit <?=$title?></p>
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

    <section class="section">
      <div class="row match-height">
        <div class="col-12">
          <div class="card">
            <div class="card-body">
              <form action="<?= base_url('kategori/update/' . $kategori['id_kategori'])?>" method="post">
                <?= csrf_field() ?>
                <div class="mb-3">
                  <label>Nama Kategori</label>
                  <input type="text" name="nama_kategori" class="form-control" value="<?= esc($kategori['nama_kategori']) ?>" required>
                </div>

                <div class="mb-3">
                  <label>Deskripsi</label>
                  <textarea name="deskripsi" class="form-control" rows="3"><?= esc($kategori['deskripsi']) ?></textarea>
                </div>

                <div class="d-flex justify-content-end">
                  <button type="submit" class="btn btn-primary me-1">Submit</button>
                  <button type="reset" class="btn btn-light-secondary">Reset</button>
                </div>
              </form>
            </div>
          </div>
        </div>
      </div>
    </section>
</div>