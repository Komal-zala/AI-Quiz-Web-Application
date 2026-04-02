<?php
session_start();
$conn = mysqli_connect("localhost", "root", "", "quiz");
if (!$conn) {
    die("Database Connection Failed");
}
?>
