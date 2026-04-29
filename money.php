<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="bootstrap/css/bootstrap.css">
    <script src="js/ajax.aspnetcdn.com_ajax_jQuery_jquery-3.7.0.js"></script>
    <script src="js/bootstrap.bundle.min.js"></script>
    <link rel="stylesheet" href="css/money.css">
    <link rel="stylesheet" href="css/home.css">
    <link rel="stylesheet" href="css/transfert.css">
    <title>Money-ko</title>
</head>
<body>
<?php 
include('connectBDD.php');
if (session_status() == PHP_SESSION_NONE) {
  session_start();
  }
  if($_SESSION['user'] =="" ) {
    header('location:index.php');
}
  
    include('head.php');
    $money=$_GET['id'];
    ?>
    <div class="container">
      <?php include($money.".php.");
  
?>
</div>
    
</body>
</html>








