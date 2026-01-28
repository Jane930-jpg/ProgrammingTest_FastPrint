<?php
// 1. Koneksi Database
$host = 'localhost';
$db   = 'tes_fastprint';
$user = 'root';
$pass = ''; 
$charset = 'utf8mb4';

$dsn = "mysql:host=$host;dbname=$db;charset=$charset";
$options = [
    PDO::ATTR_ERRMODE            => PDO::ERRMODE_EXCEPTION,
    PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
];

try {
    $pdo = new PDO($dsn, $user, $pass, $options);
} catch (\PDOException $e) {
    die("Koneksi Gagal: " . $e->getMessage());
}

// 2. Setup Kredensial API (Disesuaikan dengan HINT soal)
// Tanggal: 26, Bulan: 01, Tahun: 26
date_default_timezone_set('Asia/Jakarta');

$tgl = date('d'); 
$bln = date('m'); 
$thn = date('y'); 
$jam = date('H'); // Ini akan menghasilkan C14 jika dijalankan sekarang

// Format Username: tesprogrammer + tgl + bln + thn + C + jam
$username = "tesprogrammer" . $tgl . $bln . $thn . "C" . $jam;

// Format Password: bisacoding-tgl-bln-thn
$password_string = "bisacoding-" . $tgl . "-" . $bln . "-" . $thn;
$password_md5 = md5($password_string);

// TAMPILKAN UNTUK DEBUG (Hapus bagian ini jika sudah berhasil)
echo "<b>Debug Kredensial:</b><br>";
echo "URL: https://recruitment.fastprint.co.id/tes/api_tes_programmer <br>";
echo "Username: $username <br>";
echo "Password Raw: $password_string <br>";
echo "Password MD5: $password_md5 <br><hr>";

$url = "https://recruitment.fastprint.co.id/tes/api_tes_programmer";

// 3. Ambil Data dari API menggunakan CURL
$ch = curl_init($url);
curl_setopt($ch, CURLOPT_RETURNTRANSFER, true);
curl_setopt($ch, CURLOPT_POST, true);
curl_setopt($ch, CURLOPT_POSTFIELDS, [
    'username' => $username,
    'password' => $password_md5
]);

$response = curl_exec($ch);
curl_close($ch);
$result = json_decode($response, true);

// Jika gagal, coba tampilkan response mentah untuk cek error header/cookies
if (!isset($result['data'])) {
    echo "<b>Response Server:</b> " . $response . "<br>";
    die("Gagal ambil data API: " . ($result['ket'] ?? 'Cek format username/password'));
}

// 4. Looping & Simpan Data
foreach ($result['data'] as $item) {
    try {
        // A. Simpan Kategori
        $stmt = $pdo->prepare("INSERT IGNORE INTO kategori (nama_kategori) VALUES (?)");
        $stmt->execute([$item['kategori']]);
        $kategori_id = $pdo->query("SELECT id_kategori FROM kategori WHERE nama_kategori = '{$item['kategori']}'")->fetchColumn();

        // B. Simpan Status
        $stmt = $pdo->prepare("INSERT IGNORE INTO status (nama_status) VALUES (?)");
        $stmt->execute([$item['status']]);
        $status_id = $pdo->query("SELECT id_status FROM status WHERE nama_status = '{$item['status']}'")->fetchColumn();

        // C. Simpan Produk
        $sqlProduk = "REPLACE INTO produk (id_produk, nama_produk, harga, kategori_id, status_id) 
                      VALUES (?, ?, ?, ?, ?)";
        $stmt = $pdo->prepare($sqlProduk);
        $stmt->execute([
            $item['id_produk'],
            $item['nama_produk'],
            $item['harga'],
            $kategori_id,
            $status_id
        ]);

        echo "Berhasil: [" . $item['id_produk'] . "] " . $item['nama_produk'] . "<br>";
    } catch (Exception $e) {
        echo "Gagal pada ID " . $item['id_produk'] . ": " . $e->getMessage() . "<br>";
    }
}

echo "<h3>Proses Import Selesai!</h3>";