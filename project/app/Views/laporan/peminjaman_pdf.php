<style>
table { width: 100%; border-collapse: collapse; }
table, th, td { border: 1px solid black; }
th, td { padding: 5px; text-align: left; }
</style>

<h3>Laporan Peminjaman</h3>
<table>
    <thead>
        <tr>
            <th>No</th>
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
            <td><?= $p['kode_peminjaman'] ?></td>
            <td><?= $p['nama_user'] ?? '-' ?></td>
            <td><?= $p['tanggal_pinjam'] ?></td>
            <td><?= $p['tanggal_rencana_kembali'] ?></td>
            <td><?= ucfirst($p['status']) ?></td>
            <td><?= $p['catatan'] ?></td>
        </tr>
        <?php endforeach; ?>
    </tbody>
</table>