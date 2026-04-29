
<?php 
if (session_status() == PHP_SESSION_NONE) {
    session_start();
    }
include("connectBDD.php");
$num=@$_POST['num'];
$mdp=@$_POST['mdp'];
if(!empty($num) && !empty($mdp)) {
      $requete=$bdd->query("SELECT * FROM compte WHERE numero='".$num."'");
      $data=$requete->fetch();
    if ($data){
         if ($data ['pass'] === $mdp) {
            $_SESSION ['user'] = $data['name'];
            $_SESSION['num'] = $data['numero'];
            header('location:money.php?id=home');
         }
         else{
         
            $erreur="diso ny mdp";
         }
         
      }
      else {
       
         $erreur = "So de mba tsy nanao inscription ary?";
      }  
    }    
     else {
        
      $erreur ="Fenoy daholo aloha fa aza maika";
  }
  ?>
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="css/index.css">
    <link rel="stylesheet" href="bootstrap/css/bootstrap-grid.css">
    <title>LOGIN</title>

<body>
       <form method="post" action="" class="index">
        <h1>Connexion</h1>
        <?php echo "<p>$erreur</>" ?>
            <input type="number" name="num" placeholder="Numero du compte" required></br>
            <input type="password" name="mdp" placeholder="Mot de passe" required></br>
            <input type="submit" value="Se connecter" class="button">
            <p class="textbas"> <a href="inscription.php">S'inscrire ?</a></p>
            
        </form>
</body>
</html>
