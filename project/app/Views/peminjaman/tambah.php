<div id="main-content">
  <div class="page-heading">
    <div class="page-title">
      <div class="row">
        <div class="col-12 col-md-6 order-md-1 order-last">
          <h3><?=$title?></h3>
          <p class="text-subtitle text-muted">Ajukan peminjaman alat</p>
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

    <section id="basic-horizontal-layouts">
      <div class="row match-height">
        <div class="col-12">
          <div class="card">
            <div class="card-content">
              <div class="card-body">
                <form action="<?= base_url('peminjaman/simpan') ?>" method="post">
                  <?= csrf_field() ?>
                  <div class="form-body">
                    <div class="row">

                      <div class="col-md-6">
                        <div class="mb-3">
                          <label>Tanggal Pinjam</label>
                          <input type="date" name="tanggal_pinjam" class="form-control" required>
                        </div>

                        <div class="mb-3">
                          <label>Tanggal Rencana Kembali</label>
                          <input type="date" name="tanggal_rencana_kembali" class="form-control" required>
                        </div>

                        <div class="mb-3">
                          <label>Alat</label>
                          <select name="id_alat[]" class="form-select" multiple required>
                            <?php foreach($alat as $a): ?>
                              <option value="<?= $a['id_alat'] ?>"><?= esc($a['nama_alat']) ?> (<?= esc($a['kode_alat']) ?>)</option>
                            <?php endforeach; ?>
                          </select>
                          <small>Pilih satu atau lebih alat</small>
                        </div>

                        <div class="mb-3">
                          <label>Catatan</label>
                          <textarea name="catatan" class="form-control"></textarea>
                        </div>
                      </div>

                      <div class="col-sm-12 d-flex justify-content-end">
                        <button type="submit" class="btn btn-primary me-1 mb-1">Ajukan</button>
                        <button type="reset" class="btn btn-light-secondary me-1 mb-1">Reset</button>
                      </div>

                    </div>
                  </div>
                </form>
              </div>
            </div>
          </div>
        </div>
      </div>
    </section>
</div>