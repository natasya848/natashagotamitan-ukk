<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<link rel="icon" type="image/png" href="<?= base_url('assets2/img/bulet.png') ?>">
<title>Form Peminjaman</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet">
 <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600;700&family=Nunito:wght@400;600&display=swap" rel="stylesheet">

<style>
body{
    background: linear-gradient(135deg, #d6ecff, #f8fbff);
    font-family: 'Nunito', sans-serif;
    min-height: 100vh;
}

.form-card{
    background: #ffffff;
    border-radius: 24px;
    padding: 40px;
    box-shadow: 
        0 20px 40px rgba(0,0,0,0.06),
        0 5px 15px rgba(0,0,0,0.03);
    transition: all 0.3s ease;
}

.form-card:hover{
    transform: translateY(-3px);
}

/* Preview alat */
.alat-preview{
    background: #f4f9ff;
    padding: 25px;
    border-radius: 20px;
    margin-bottom: 25px;
}

.alat-preview img{
    height: 190px;
    width: 100%;
    object-fit: contain;
    border-radius: 15px;
    transition: transform 0.3s ease;
}

.alat-preview img:hover{
    transform: scale(1.05);
}

/* Typography */
h3{
    font-weight: 700;
    color: #2c3e50;
}

h5{
    font-weight: 600;
    margin-top: 10px;
}

.text-muted{
    font-size: 0.9rem;
}

/* Form styling */
.form-control{
    border-radius: 12px;
    padding: 10px 14px;
    border: 1px solid #e3eaf2;
    transition: all 0.2s ease;
}

.form-control:focus{
    border-color: #5DADE2;
    box-shadow: 0 0 0 0.15rem rgba(93,173,226,0.25);
}

/* Button styling */
.btn-primary{
    background: linear-gradient(135deg, #5DADE2, #3498DB);
    border: none;
    border-radius: 30px;
    padding: 12px;
    font-weight: 600;
    letter-spacing: 0.5px;
    transition: all 0.3s ease;
}

.btn-primary:hover{
    background: linear-gradient(135deg, #3498DB, #2E86C1);
    transform: translateY(-2px);
    box-shadow: 0 8px 20px rgba(52,152,219,0.3);
}

/* Responsive spacing */
@media (max-width: 768px){
    .form-card{
        padding: 25px;
    }
}
</style>
</head>

<body>

<div class="container py-5">
<div class="row justify-content-center">
<div class="col-md-7">

<div class="form-card">

<h3 class="mb-4 text-center">Form Peminjaman Powerbank</h3>

<!-- DETAIL ALAT -->
<div class="alat-preview text-center mb-4">

    <?php if ($alat['foto']) : ?>
        <img src="<?= base_url('uploads/alat/'.$alat['foto']) ?>" class="img-fluid mb-3">
    <?php else : ?>
        <img src="<?= base_url('assets/no-image.png') ?>" class="img-fluid mb-3">
    <?php endif; ?>

    <h5><?= esc($alat['nama_alat']) ?></h5>
    <small class="text-muted">
        <?= esc($alat['nama_kategori']) ?> | 
        <?= esc($alat['kapasitas']) ?>
    </small>
</div>

<form action="<?= base_url('masyarakat/simpan_pinjam') ?>" method="post">
<?= csrf_field() ?>

<input type="hidden" name="id_alat" value="<?= $alat['id_alat'] ?>">

<div class="mb-3">
<label>Tanggal Pinjam</label>
<input type="date" name="tanggal_pinjam" 
       class="form-control" 
       min="<?= date('Y-m-d') ?>" 
       required>
</div>

<div class="mb-3">
    <label>Jumlah yang dipinjam</label>
    <select name="jumlah" class="form-control" required>
        <?php 
        $maxPinjam = 5;
        $maxPinjam = ($alat['stok'] < 5) ? 1 : $maxPinjam;

        for($i=1; $i<=$maxPinjam; $i++) {
            echo '<option value="'.$i.'">'.$i.'</option>';
        }
        ?>
    </select>
</div>

<div class="mb-3">
<label>Rencana Tanggal Kembali</label>
<input type="date" name="tanggal_rencana_kembali" 
       class="form-control" 
       min="<?= date('Y-m-d') ?>" 
       required>
</div>

<div class="mb-3">
<label>Catatan (Opsional)</label>
<textarea name="catatan" 
          class="form-control" 
          rows="3"
          placeholder="Tambahkan catatan jika diperlukan"></textarea>
</div>

<div class="d-grid">
<button type="submit" class="btn btn-primary">
<i class="bi bi-lightning-charge"></i> Ajukan Peminjaman
</button>
</div>

</form>

</div>
</div>
</div>
</div>

</body>
</html>