<?php
declare(strict_types=1);

$host = 'sql205.infinityfree.com';
$user = 'if0_43724971';
$pass = 'YOUR_INFINITYFREE_DATABASE_PASSWORD';
$db = 'if0_43724971_ayuniya';

$dsn = "mysql:host={$host};dbname={$db};charset=utf8mb4";

$pdo = new PDO($dsn, $user, $pass, [
    PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,
    PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
    PDO::ATTR_EMULATE_PREPARES => false,
]);
