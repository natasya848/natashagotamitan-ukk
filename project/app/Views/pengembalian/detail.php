<div id="main-content">
    <div class="page-heading">
        <h3><?= $title ?></h3>
        <p class="text-subtitle text-muted">Detail pengembalian</p>
    </div>

    <section class="section">
        <div class="card">
            <div class="card-body">
                <table class="table table-bordered">
                    <tr>
                        <th>Kode Peminjaman</th>
                        <td><?= esc($pengembalian['kode_peminjaman']) ?></td>
                    </tr>
                    <tr>
                        <th>Tanggal Kembali</th>
                        <td><?= date('d-m-Y H:i', strtotime($pengembalian['tanggal_kembali'])) ?></td>
                    </tr>
                    <tr>
                        <th>Status Verifikasi</th>
                        <td><?= $pengembalian['status_verifikasi'] ?></td>
                    </tr>
                    <tr>
                        <th>Diterima Oleh</th>
                        <td><?= esc($pengembalian['nama_petugas'] ?? '-') ?></td>
                    </tr>
                    <tr>
                        <th>Kondisi Saat Kembali</th>
                        <td><?= esc($pengembalian['kondisi_saat_kembali']) ?></td>
                    </tr>
                    <tr>
                        <th>Catatan</th>
                        <td><?= esc($pengembalian['catatan']) ?></td>
                    </tr>
                </table>
                <a href="<?= base_url('pengembalian') ?>" class="btn btn-secondary mt-3">Kembali</a>
            </div>
        </div>
    </section>
</div>