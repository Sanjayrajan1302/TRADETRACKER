<?php
header("Content-Type: application/json");
header("Access-Control-Allow-Origin: *");
header("Access-Control-Allow-Methods: POST");
header("Access-Control-Allow-Headers: Content-Type, Access-Control-Allow-Headers, Authorization, X-Requested-With");

$host = "localhost";      
$dbname = "tradetracker"; 
$username = "root";       
$password = "";           

try {
    $conn = new PDO("mysql:host=$host;dbname=$dbname;charset=utf8", $username, $password);
    $conn->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);

    // ✅ Get email from POST form-data
    $email = $_POST['email'] ?? '';

    if (empty($email)) {
        echo json_encode([
            "status" => "error",
            "message" => "Email is required"
        ]);
        exit;
    }

    // ✅ Fetch statistics
    $stmt = $conn->prepare("
        SELECT 
            COUNT(*) AS total_trades,
            SUM(CASE WHEN profit_loss > 0 THEN 1 ELSE 0 END) AS winning_trades,
            SUM(CASE WHEN profit_loss <= 0 THEN 1 ELSE 0 END) AS losing_trades,
            ROUND(AVG(CASE WHEN profit_loss > 0 THEN profit_loss END), 2) AS avg_profit,
            ROUND(AVG(CASE WHEN profit_loss < 0 THEN profit_loss END), 2) AS avg_loss,
            MAX(profit_loss) AS best_trade,
            MIN(profit_loss) AS worst_trade
        FROM trades 
        WHERE email = :email
    ");
    $stmt->bindParam(":email", $email);
    $stmt->execute();

    $stats = $stmt->fetch(PDO::FETCH_ASSOC);

    // ✅ Calculate win rate safely
    $total = (int) $stats['total_trades'];
    $wins  = (int) $stats['winning_trades'];
    $winRate = $total > 0 ? round(($wins / $total) * 100, 2) : 0;

    $response = [
        "status" => "success",
        "message" => "Statistics fetched successfully",
        "data" => [
            "total_trades" => $total,
            "win_rate" => $winRate,
            "avg_profit" => $stats['avg_profit'] ?? 0,
            "avg_loss" => $stats['avg_loss'] ?? 0,
            "best_trade" => $stats['best_trade'] ?? 0,
            "worst_trade" => $stats['worst_trade'] ?? 0
        ]
    ];

    echo json_encode($response);

} catch (PDOException $e) {
    echo json_encode([
        "status" => "error",
        "message" => "Query failed: " . $e->getMessage()
    ]);
}
