<?php
header("Content-Type: application/json");
header("Access-Control-Allow-Origin: *");

// ✅ Direct DB connection (no require_once)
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

// ✅ Get user_id (optional filter)
$user_id = isset($_GET['user_id']) ? intval($_GET['user_id']) : null;

try {
    // ✅ Fetch all trades (or filter by user_id if given)
    if ($user_id) {
        $stmt = $conn->prepare("SELECT * FROM trades WHERE user_id = ?");
        $stmt->execute([$user_id]);
    } else {
        $stmt = $conn->prepare("SELECT * FROM trades");
        $stmt->execute();
    }

    $trades = $stmt->fetchAll(PDO::FETCH_ASSOC);

    // ✅ Compute stats
    $totalTrades = count($trades);
    $wins = 0;
    $losses = 0;
    $totalProfit = 0;
    $totalLoss = 0;
    $bestTrade = null;
    $worstTrade = null;

    foreach ($trades as $trade) {
        $pl = $trade['profit_loss'];

        if ($pl > 0) {
            $wins++;
            $totalProfit += $pl;
        } elseif ($pl < 0) {
            $losses++;
            $totalLoss += $pl;
        }

        if ($bestTrade === null || $pl > $bestTrade) {
            $bestTrade = $pl;
        }
        if ($worstTrade === null || $pl < $worstTrade) {
            $worstTrade = $pl;
        }
    }

    $avgProfit = $wins > 0 ? $totalProfit / $wins : 0;
    $avgLoss = $losses > 0 ? $totalLoss / $losses : 0;
    $winRate = $totalTrades > 0 ? ($wins / $totalTrades) * 100 : 0;

    echo json_encode([
        "status" => "success",
        "total_trades" => $totalTrades,
        "avg_profit" => round($avgProfit, 2),
        "avg_loss" => round($avgLoss, 2),
        "best_trade" => $bestTrade,
        "worst_trade" => $worstTrade,
        "win_rate" => round($winRate, 2),
        "data" => $trades
    ]);

} catch (PDOException $e) {
    echo json_encode([
        "status" => "error",
        "message" => "Query failed: " . $e->getMessage()
    ]);
}
?>
