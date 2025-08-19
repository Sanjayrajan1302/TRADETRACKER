<?php
// Enable error reporting (for debugging in XAMPP)
error_reporting(E_ALL);
ini_set('display_errors', 1);

// Set JSON response type
header('Content-Type: application/json');

// Database connection (XAMPP default settings)
$host = "127.0.0.1";        // or "localhost"
$db   = "tradetracker";     // ✅ replace with your DB name
$user = "root";             // ✅ default MySQL user in XAMPP
$pass = "";                 // ✅ default password is empty in XAMPP

try {
    $conn = new PDO("mysql:host=$host;dbname=$db;charset=utf8", $user, $pass);
    $conn->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
} catch (PDOException $e) {
    echo json_encode([
        "success" => false,
        "message" => "Database connection failed: " . $e->getMessage()
    ]);
    exit();
}

// Handle POST request
if ($_SERVER["REQUEST_METHOD"] === "POST") {
    // Grab inputs
    $name     = trim($_POST['name'] ?? '');
    $email    = trim($_POST['email'] ?? '');
    $password = $_POST['password'] ?? '';

    // Validate inputs
    if (empty($name) || empty($email) || empty($password)) {
        echo json_encode(["success" => false, "message" => "All fields are required."]);
        exit();
    }

    try {
        // Check if email already exists
        $stmt = $conn->prepare("SELECT id FROM users WHERE email = ?");
        $stmt->execute([$email]);

        if ($stmt->rowCount() > 0) {
            echo json_encode(["success" => false, "message" => "Email is already registered."]);
            exit();
        }

        // Hash password
        $hashedPassword = password_hash($password, PASSWORD_DEFAULT);

        // Insert user
        $stmt = $conn->prepare("INSERT INTO users (name, email, password) VALUES (?, ?, ?)");
        $stmt->execute([$name, $email, $hashedPassword]);

        echo json_encode(["success" => true, "message" => "Signup successful."]);
    } catch (PDOException $e) {
        echo json_encode([
            "success" => false,
            "message" => "Database error: " . $e->getMessage()
        ]);
    }
} else {
    // Wrong HTTP method
    http_response_code(405);
    echo json_encode(["success" => false, "message" => "Only POST method is allowed."]);
}
?>

