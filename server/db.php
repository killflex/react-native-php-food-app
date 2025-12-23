<?php
// db.php
header("Content-Type: application/json; charset=UTF-8");
$host = "localhost";
$db = "shopeefood_modul"; // Pastikan nama DB sesuai
$user = "root";
$pass = ""; // ubah bila ada password database
$charset = "utf8mb4";
$dsn = "mysql:host=$host;dbname=$db;charset=$charset";
$options = [
    PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,
    PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC
];
try {
    $pdo = new PDO($dsn, $user, $pass, $options);
} catch (PDOException $e) {
    http_response_code(500);
    echo json_encode(["success"=>false, "message"=>"DB connection failed"]);
    exit;
}
?>