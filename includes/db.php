<?php
$host = "todo-db";     
$user = "root";
$pass = "rootpassword";
$dbname = "todo_list";

$conn = new mysqli($host, $user, $pass, $dbname);

if ($conn->connect_error) {
    die("Connection failed: " . $conn->connect_error);
}
?>
