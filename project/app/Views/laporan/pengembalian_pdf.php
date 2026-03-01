<style>
table { width: 100%; border-collapse: collapse; }
table, th, td { border: 1px solid black; }
th, td { padding: 5px; text-align: left; }
</style>

<h3>Laporan Pengembalian</h3>
<table>
    <thead>
        <tr>
            <th>No</th>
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
            <td><?= $p['kode_peminjaman'] ?></td>
            <td><?= $p['nama_user'] ?? '-' ?></td>
            <td><?= $p['tanggal_kembali'] ?></td>
            <td><?= $p['kondisi_saat_kembali'] ?></td>
            <td><?= $p['petugas'] ?? '-' ?></td>
            <td><?= ucfirst($p['status_verifikasi']) ?></td>
            <td><?= $p['catatan'] ?></td>
        </tr>
        <?php endforeach; ?>
    </tbody>
</table>