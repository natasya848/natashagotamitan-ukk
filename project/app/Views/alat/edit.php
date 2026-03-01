<div id="main-content">
  <div class="page-heading">
    <div class="page-title">
      <div class="row">
        <div class="col-12 col-md-6 order-md-1 order-last">
          <h3><?=$title?></h3>
          <p class="text-subtitle text-muted">
            Silakan edit <?=$title?>
          </p>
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
                <form class="form-horizontal form-label-left" novalidate 
                  action="<?= base_url('alat/update/' . $alat['id_alat']) ?>" 
                  method="post" 
                  enctype="multipart/form-data">
                  <?= csrf_field() ?>
                  <div class="form-body">
                    <div class="row">

                      <div class="col-md-6">

                        <div class="mb-3">
                          <label>Kode Alat</label>
                          <input type="text" name="kode_alat" class="form-control" value="<?= esc($alat['kode_alat']) ?>" required>
                        </div>

                        <div class="mb-3">
                          <label>Nama Alat</label>
                          <input type="text" name="nama_alat" class="form-control" value="<?= esc($alat['nama_alat']) ?>" required>
                        </div>

                        <div class="mb-3">
                            <label>Kategori</label>
                            <select name="id_kategori" class="form-select" required>
                                <option value="">-- Pilih Kategori --</option>
                                <?php foreach ($kategori as $k): ?>
                                    <option value="<?= $k['id_kategori'] ?>"
                                        <?= $alat['id_kategori'] == $k['id_kategori'] ? 'selected' : '' ?>>
                                        <?= esc($k['nama_kategori']) ?>
                                    </option>
                                <?php endforeach; ?>
                            </select>
                        </div>

                        <div class="mb-3">
                          <label>Kapasitas</label>
                          <input type="text" name="kapasitas" class="form-control" value="<?= esc($alat['kapasitas']) ?>" placeholder="Contoh: 10000 mAh" required>
                        </div>

                        <div class="mb-3">
                          <label>Kondisi</label>
                          <select name="kondisi" class="form-select" required>
                            <option value="Baik" <?= $alat['kondisi']=='Baik'?'selected':'' ?>>Baik</option>
                            <option value="Rusak" <?= $alat['kondisi']=='Rusak'?'selected':'' ?>>Rusak</option>
                            <option value="Perlu Servis" <?= $alat['kondisi']=='Perlu Servis'?'selected':'' ?>>Perlu Servis</option>
                          </select>
                        </div>

                        <div class="mb-3">
                          <label>Status</label>
                          <select name="status" class="form-select" required>
                            <option value="Tersedia" <?= $alat['status']=='Tersedia'?'selected':'' ?>>Tersedia</option>
                            <option value="Dipinjam" <?= $alat['status']=='Dipinjam'?'selected':'' ?>>Dipinjam</option>
                          </select>
                        </div>

                        <div class="mb-3">
                          <label>Lokasi</label>
                          <input type="text" name="lokasi" class="form-control" value="<?= esc($alat['lokasi']) ?>" placeholder="Lokasi penyimpanan" required>
                        </div>

                        <div class="mb-3">
                          <label>Foto Alat</label>

                          <?php if (!empty($alat['foto'])): ?>
                            <div class="mb-2">
                              <img src="<?= base_url('uploads/alat/'.$alat['foto']) ?>" 
                                  style="max-height:150px;" 
                                  class="img-thumbnail">
                            </div>
                          <?php endif; ?>

                          <input type="file" name="foto" class="form-control" accept="image/*" onchange="previewImage(event)">
                          <small class="text-muted">Kosongkan jika tidak ingin mengganti foto</small>

                          <div class="mt-3">
                            <img id="preview" src="#" style="display:none; max-height:150px;" class="img-thumbnail">
                          </div>
                        </div>

                      </div>

                      <div class="col-sm-12 d-flex justify-content-end">
                        <button type="submit" class="btn btn-primary me-1 mb-1">Submit</button>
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

<script>
function previewImage(event) {
    const reader = new FileReader();
    reader.onload = function(){
        const output = document.getElementById('preview');
        output.src = reader.result;
        output.style.display = 'block';
    };
    reader.readAsDataURL(event.target.files[0]);
}
</script>