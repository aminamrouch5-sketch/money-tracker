<?php
$dsn    = "mysql:host=localhost;dbname=moneytracker;charset=utf8mb4";
$dbuser = "money_user";
$dbpass = "123";

try {
    $conn = new PDO($dsn, $dbuser, $dbpass);
    $conn->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
} catch (PDOException $e) {
    echo "erre" . $e->getMessage();
}
?>