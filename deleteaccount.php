<?php
header('Content-Type: application/json; charset=utf-8');
error_reporting(E_ALL);
ini_set('display_errors', 1);

// ✅ Database connection (directly here, not using dp.php)
$host = "localhost";
$dbname = "tradetracker"; 
$username = "root";       
$password = "";           

try {
    $conn = new PDO("mysql:host=$host;dbname=$dbname;charset=utf8", $username, $password);
    $conn->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
} catch (PDOException $e) {
    echo json_encode([
        "success" => false,
        "message" => "Database connection failed: " . $e->getMessage()
    ]);
    exit;
}

$response = ["success" => false, "message" => ""];

// ✅ Only allow POST requests
if ($_SERVER["REQUEST_METHOD"] === "POST") {

    // Read JSON input if sent
    $rawData = file_get_contents("php://input");
    $data = json_decode($rawData, true);

    // Get email from JSON OR form-data
    $email = trim($data['email'] ?? $_POST['email'] ?? '');

    if ($email === '') {
        $response["message"] = "Email is required.";
    } else {
        try {
            // Check if user exists
            $checkStmt = $conn->prepare("SELECT id FROM users WHERE email = ?");
            $checkStmt->execute([$email]);

            if ($checkStmt->rowCount() === 0) {
                $response["message"] = "User not found.";
            } else {
                // Delete user
                $stmt = $conn->prepare("DELETE FROM users WHERE email = ?");
                $stmt->execute([$email]);

                $response["success"] = true;
                $response["message"] = "Account deleted successfully.";
            }
        } catch (Exception $e) {
            $response["message"] = "Error: " . $e->getMessage();
        }
    }
} else {
    http_response_code(405);
    $response["message"] = "Only POST method is allowed.";
}

echo json_encode($response);
exit;
?>
