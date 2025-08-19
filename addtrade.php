<?php
header("Content-Type: application/json");
header("Access-Control-Allow-Origin: *");
header("Access-Control-Allow-Methods: POST");
header("Access-Control-Allow-Headers: Content-Type, Access-Control-Allow-Headers, Authorization, X-Requested-With");

require_once 'dp.php'; // ✅ Database connection

try {
    // Extract form-data fields
    $email         = $_POST['email'] ?? '';
    $symbol        = $_POST['symbol'] ?? '';
    $entry_price   = $_POST['entry_price'] ?? 0;
    $exit_price    = $_POST['exit_price'] ?? 0;
    $profit_loss   = $_POST['profit_loss'] ?? 0;
    $buy_sell      = $_POST['buy_sell'] ?? '';
    $strategy      = $_POST['strategy'] ?? '';
    $position_size = $_POST['position_size'] ?? 0;
    $exit_reason   = $_POST['exit_reason'] ?? '';
    $rrr           = $_POST['rrr'] ?? '';
    $remarks       = $_POST['remarks'] ?? '';

    if (empty($email) || empty($symbol)) {
        echo json_encode(["status" => "error", "message" => "Email and Symbol are required"]);
        exit;
    }

    // 📂 Handle file upload (screenshot)
    $uploadDir = __DIR__ . "/uploads/";
    if (!file_exists($uploadDir)) {
        mkdir($uploadDir, 0777, true); // Create folder if not exists
    }

    $screenshotPath = null;

    if (isset($_FILES['screenshot']) && $_FILES['screenshot']['error'] === UPLOAD_ERR_OK) {
        $fileTmp  = $_FILES['screenshot']['tmp_name'];
        $fileName = time() . "_" . basename($_FILES['screenshot']['name']);
        $targetFile = $uploadDir . $fileName;

        // Move uploaded file
        if (move_uploaded_file($fileTmp, $targetFile)) {
            $screenshotPath = "uploads/" . $fileName; // Store relative path
        } else {
            echo json_encode(["status" => "error", "message" => "Failed to upload screenshot"]);
            exit;
        }
    }

    // Prepare SQL
    $sql = "INSERT INTO trades 
        (email, symbol, entry_price, exit_price, profit_loss, buy_sell, strategy, position_size, exit_reason, rrr, remarks, screenshot) 
        VALUES 
        (:email, :symbol, :entry_price, :exit_price, :profit_loss, :buy_sell, :strategy, :position_size, :exit_reason, :rrr, :remarks, :screenshot)";

    $stmt = $pdo->prepare($sql);

    // Bind parameters
    $stmt->bindParam(':email', $email);
    $stmt->bindParam(':symbol', $symbol);
    $stmt->bindParam(':entry_price', $entry_price);
    $stmt->bindParam(':exit_price', $exit_price);
    $stmt->bindParam(':profit_loss', $profit_loss);
    $stmt->bindParam(':buy_sell', $buy_sell);
    $stmt->bindParam(':strategy', $strategy);
    $stmt->bindParam(':position_size', $position_size);
    $stmt->bindParam(':exit_reason', $exit_reason);
    $stmt->bindParam(':rrr', $rrr);
    $stmt->bindParam(':remarks', $remarks);
    $stmt->bindParam(':screenshot', $screenshotPath);

    if ($stmt->execute()) {
        echo json_encode(["status" => "success", "message" => "Trade saved successfully"]);
    } else {
        echo json_encode(["status" => "error", "message" => "Failed to save trade"]);
    }

} catch (Exception $e) {
    echo json_encode(["status" => "error", "message" => $e->getMessage()]);
}
