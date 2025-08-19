<?php
// ✅ JSON & CORS headers
header("Content-Type: application/json");
header("Access-Control-Allow-Origin: *");
header("Access-Control-Allow-Headers: Content-Type");
header("Access-Control-Allow-Methods: POST");

// ✅ Only allow POST
if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
    echo json_encode(["success" => false, "error" => "Invalid request method"]);
    exit;
}

// ✅ Error reporting for debugging (disable in production)
ini_set('display_errors', 1);
ini_set('display_startup_errors', 1);
error_reporting(E_ALL);

// ✅ Validate required fields
$required = ['user_id', 'symbol', 'entry_price', 'exit_price'];
foreach ($required as $field) {
    if (!isset($_POST[$field]) || trim($_POST[$field]) === '') {
        echo json_encode(["success" => false, "error" => "Missing required field: $field"]);
        exit;
    }
}

// ✅ Assign fields
$user_id         = (int)$_POST['user_id'];
$symbol          = trim($_POST['symbol']);
$entry_price     = (float)$_POST['entry_price'];
$exit_price      = (float)$_POST['exit_price'];
$buy_or_sell     = $_POST['buy_or_sell'] ?? '';
$strategy        = $_POST['strategy'] ?? '';
$position_size   = isset($_POST['position_size']) ? (int)$_POST['position_size'] : 0;
$exit_reason     = $_POST['exit_reason'] ?? '';
$rrr             = $_POST['rrr'] ?? '';
$profit_loss     = isset($_POST['profit_loss']) ? (float)$_POST['profit_loss'] : 0.0;
$remarks         = $_POST['remarks'] ?? null;
$screenshot_link = $_POST['screenshot_link'] ?? null;
$screenshot = $POST['screenshot'] ?? null;

// ✅ DB connection
$conn = new mysqli("localhost", "root", "", "tradetracker");
if ($conn->connect_error) {
    echo json_encode(["success" => false, "error" => "Database connection failed: " . $conn->connect_error]);
    exit;
}

// ✅ Prepare query
$stmt = $conn->prepare("
    INSERT INTO trades (
        user_id, symbol, entry_price, exit_price,
        buy_sell, strategy, position_size,
        exit_reason, rrr, profit_loss,
        remarks, screenshot_link,screenshot
    ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?,?)
");

if (!$stmt) {
    echo json_encode(["success" => false, "error" => "Prepare failed: " . $conn->error]);
    $conn->close();
    exit;
}

$stmt->bind_param(
    "isddssissdss",
    $user_id,
    $symbol,
    $entry_price,
    $exit_price,
    $buy_or_sell,
    $strategy,
    $position_size,
    $exit_reason,
    $rrr,
    $profit_loss,
    $remarks,
    $screenshot_link,
);

if ($stmt->execute()) {
    echo json_encode(["success" => true, "message" => "Trade saved successfully"]);
} else {
    echo json_encode(["success" => false, "error" => "Execution failed: " . $stmt->error]);
}

$stmt->close();
$conn->close();
?>
