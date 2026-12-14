
<?php
require_once 'config/database.php';

$query = "SELECT id_ekskul, nama_ekskul, deskripsi, kuota, lokasi_default
          FROM ekstrakurikuler
          ORDER BY nama_ekskul ASC";

$stmt = $pdo->prepare($query);
$stmt->execute();

$ekstrakurikuler = $stmt->fetchAll();
?>

<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>EkskulHub - Kegiatan Ekstrakurikuler</title>
    <link rel="stylesheet" href="assets/css/style.css">
</head>
<body>

<header>
    <div class="container">
        <h1>EkskulHub</h1>
        <nav>
            <a href="index.php">Beranda</a>
            <a href="#tentang">Tentang</a>
            <a href="#kegiatan">Kegiatan</a>
            <a href="#kontak">Kontak</a>
        </nav>
    </div>
</header>

<main>
    <section class="hero">
        <div class="container">
            <h2>Temukan Minat dan Bakatmu!</h2>
            <p>
                Bergabunglah dengan kegiatan ekstrakurikuler
                dan kembangkan potensi dirimu bersama EkskulHub.
            </p>
            <a href="#kegiatan" class="btn">Lihat Kegiatan</a>
        </div>
    </section>

    <section id="tentang" class="section">
        <div class="container">
            <h2>Tentang EkskulHub</h2>
            <p>
                EkskulHub merupakan sistem informasi berbasis web
                untuk mempermudah pengelolaan pendaftaran dan
                penjadwalan kegiatan ekstrakurikuler di sekolah.
            </p>
        </div>
    </section>

    <section id="kegiatan" class="section">
        <div class="container">
            <h2>Kegiatan Ekstrakurikuler</h2>
            <p>Temukan kegiatan yang sesuai dengan minatmu.</p>

            <div class="kegiatan-container">
                <?php if (count($ekstrakurikuler) > 0): ?>

                    <?php foreach ($ekstrakurikuler as $ekskul): ?>
                        <div class="kegiatan-card">
                            <h3>
                                <?= htmlspecialchars($ekskul['nama_ekskul']) ?>
                            </h3>

                            <p>
                                <?= htmlspecialchars($ekskul['deskripsi'] ?? 'Belum ada deskripsi.') ?>
                            </p>

                            <p>
                                Kuota: <?= (int) $ekskul['kuota'] ?> siswa
                            </p>

                            <p>
                                Lokasi: <?= htmlspecialchars($ekskul['lokasi_default'] ?? 'Belum ditentukan') ?>
                            </p>
                        </div>
                    <?php endforeach; ?>

                <?php else: ?>
                    <p>Belum ada kegiatan ekstrakurikuler.</p>
                <?php endif; ?>
            </div>
        </div>
    </section>
</main>

<footer id="kontak">
    <p>&copy; 2026 EkskulHub. Semua Hak Dilindungi.</p>
</footer>

</body>
</html>
