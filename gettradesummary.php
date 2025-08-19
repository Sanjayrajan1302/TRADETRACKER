<?php
header("Content-Type: application/json");
header("Access-Control-Allow-Origin: *");

// ✅ Direct DB connection
$host = "localhost";      
$dbname = "tradetracker"; 
$username = "root";       
$password = "";           

try {
    $conn = new PDO("mysql:host=$host;dbname=$dbname;charset=utf8", $username, $password);
    $conn->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
} catch (PDOException $e) {
    die(json_encode([
        "status" => "error",
        "message" => "Database connection failed: " . $e->getMessage()
    ]));
}

// Get email from GET
$email = $_GET['email'] ?? null;
if (!$email) {
    echo json_encode(["status" => "error", "message" => "Missing email"]);
    exit;
}

try {
    // ✅ Fetch all trades for the user
    $stmt = $conn->prepare("
        SELECT 
            id,
            email,
            symbol,
            entry_price,
            exit_price,
            profit_loss,
            buy_sell,
            strategy,
            position_size,
            exit_reason,
            rrr,
            created_at,
            remarks,
            screenshot
        FROM trades
        WHERE email = :email
        ORDER BY id DESC
    ");
    $stmt->execute(['email' => $email]);
    $trades = $stmt->fetchAll(PDO::FETCH_ASSOC);

    // ✅ Add screenshot URL if available
    foreach ($trades as &$trade) {
        $trade['screenshot_url'] = !empty($trade['screenshot'])
            ? "http://localhost/tradetracker/screenshots/" . $trade['screenshot']
            : null;
    }

    echo json_encode([
        "status" => "success",
        "data" => $trades
    ]);

} catch (PDOException $e) {
    echo json_encode([
        "status" => "error",
        "message" => "Query failed: " . $e->getMessage()
    ]);
}
?>
