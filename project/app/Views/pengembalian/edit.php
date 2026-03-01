<div id="main-content">
    <div class="page-heading">
        <h3><?= $title ?></h3>
        <p class="text-subtitle text-muted">Edit data pengembalian</p>
    </div>

    <section class="section">
        <div class="card">
            <div class="card-body">
                <form action="<?= base_url('pengembalian/update/' . $pengembalian['id_pengembalian']) ?>" method="post">
                    <?= csrf_field() ?>
                    <div class="mb-3">
                        <label>Peminjaman</label>
                        <select name="id_peminjaman" class="form-select" required>
                            <option value="">-- Pilih Peminjaman --</option>
                            <?php foreach($peminjaman as $p): ?>
                                <option value="<?= $p['id_peminjaman'] ?>" <?= $pengembalian['id_peminjaman']==$p['id_peminjaman']?'selected':'' ?>>
                                    <?= $p['kode_peminjaman'] ?> - <?= $p['nama_user'] ?>
                                </option>
                            <?php endforeach; ?>
                        </select>
                    </div>
                    <div class="mb-3">
                        <label>Tanggal Kembali</label>
                        <input type="datetime-local" name="tanggal_kembali" class="form-control" value="<?= date('Y-m-d\TH:i', strtotime($pengembalian['tanggal_kembali'])) ?>" required>
                    </div>
                    <div class="mb-3">
                        <label>Kondisi Saat Kembali</label>
                        <input type="text" name="kondisi_saat_kembali" class="form-control" value="<?= esc($pengembalian['kondisi_saat_kembali']) ?>" required>
                    </div>
                    <div class="mb-3">
                        <label>Catatan</label>
                        <textarea name="catatan" class="form-control"><?= esc($pengembalian['catatan']) ?></textarea>
                    </div>
                    <button type="submit" class="btn btn-primary">Update</button>
                </form>
            </div>
        </div>
    </section>
</div>