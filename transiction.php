<?php
if ($_SERVER["REQUEST_METHOD"] == "POST") {
    $amount = $_POST['amount'];
    $description = $_POST['descriptions'];
    $transictionDate = $_POST['transiction_date'];
    $type = $_POST['type'];
    $category_id = $_POST['category_id'];
    try {
        require "./dbconnection.php";
        $query = 'INSERT INTO transictions (amount,descriptions,type,transiction_date,category_id) VALUES (?,?,?,?,?)';
        $stmt = $conn->prepare($query);
        $stmt->execute([$amount, $description, $type, $transictionDate, $category_id]);
    } catch (Throwable $e) {
        echo "error";
    }
} else {
    header('Location: ../index.html');
}
?>