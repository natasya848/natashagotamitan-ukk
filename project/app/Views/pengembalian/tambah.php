<div id="main-content">
    <div class="page-heading">
        <h3><?= $title ?></h3>
        <p class="text-subtitle text-muted">Silakan masukkan data pengembalian</p>
    </div>

    <section class="section">
        <div class="card">
            <div class="card-body">
                <form action="<?= base_url('pengembalian/simpan') ?>" method="post">
                    <?= csrf_field() ?>
                    <div class="mb-3">
                        <label>Peminjaman</label>
                        <select name="id_peminjaman" class="form-select" required>
                            <option value="">-- Pilih Peminjaman --</option>
                            <?php foreach($peminjaman as $p): ?>
                                <option value="<?= $p['id_peminjaman'] ?>">
                                  <?= $p['kode_peminjaman'] ?> - <?= $p['nama_user'] ?>
                              </option>
                            <?php endforeach; ?>
                        </select>
                    </div>
                    <div class="mb-3">
                        <label>Tanggal Kembali</label>
                        <input type="datetime-local" name="tanggal_kembali" class="form-control" required>
                    </div>
                    <div class="mb-3">
                        <label>Kondisi Saat Kembali</label>
                        <input type="text" name="kondisi_saat_kembali" class="form-control" required>
                    </div>
                    <div class="mb-3">
                        <label>Catatan</label>
                        <textarea name="catatan" class="form-control"></textarea>
                    </div>
                    <button type="submit" class="btn btn-primary">Submit</button>
                    <button type="reset" class="btn btn-light-secondary">Reset</button>
                </form>
            </div>
        </div>
    </section>
</div>