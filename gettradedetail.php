<?php
require 'dp.php';
header("Content-Type: application/json");

$trade_id = $_GET['id'] ?? null;

if (!$trade_id) {
    echo json_encode(["status" => "error", "message" => "Missing trade id"]);
    exit;
}

$stmt = $conn->prepare("SELECT * FROM trades WHERE id = :id");
$stmt->execute(['id' => $trade_id]);
$trade = $stmt->fetch(PDO::FETCH_ASSOC);

if ($trade) {
    echo json_encode(["status" => "success", "data" => $trade]);
} else {
    echo json_encode(["status" => "error", "message" => "Trade not found"]);
}
