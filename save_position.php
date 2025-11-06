<?php
$host = "localhost";
$user = "root";
$pass = "";
$db = "controlpositions";

$conn = new mysqli($host, $user, $pass, $db);

if ($conn->connect_error) {
  die("Connection failed: " . $conn->connect_error);
}

$servo1 = $_POST['servo1'];
$servo2 = $_POST['servo2'];
$servo3 = $_POST['servo3'];
$servo4 = $_POST['servo4'];

$sql = "INSERT INTO positions (servo1, servo2, servo3, servo4)
        VALUES ('$servo1', '$servo2', '$servo3', '$servo4')";
$conn->query($sql);
$conn->close();
?>
