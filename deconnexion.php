<?php
if (session_status() == PHP_SESSION_NONE) {
  session_start();
  }
$_SESSION['user']== "";
session_destroy();
header('location:index.php');

?>