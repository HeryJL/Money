<?php 
session_start();
include("connectBDD.php");
$nom=@$_POST['nom'];
$mail=@$_POST['mail'];
$mp1=@$_POST['mp1'];
$mp2=@$_POST['mp2'];
$num=@$_POST['num'];
if (isset($nom) && isset($mail) && isset($mp1) && isset($mp2) && isset($num) ) {
    if ($mp1 == $mp2) {
        $req=$bdd->query("SELECT * FROM compte WHERE numero='$num'");
        $data=$req->fetch();
        if($data) {
            $erreur= "Numero deja utilise";
        }
        else{
            $req=$bdd->query("INSERT INTO compte(name,numero,pass,sold) VALUES ('$nom','$num','$mp1',1000)");
           
            if ($req)  {
                $_SESSION['user']=$nom;
                header('location:money.php?id=home');
            }
            else {
                echo "noooo";
            }
        }   
    }
    else {
        $erreur="Mot de pass differents";
    }
}
else {
    $erreur="Veiller remplir le formulaire";
}


?>
<meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="css/index.css">
    <script src="js/ajax.aspnetcdn.com_ajax_jQuery_jquery-3.7.0.js"></script>
    <link rel="stylesheet" href="bootstrap/css/bootstrap-grid.css">
    <title>SIGN IN</title>

<body>


    <form  method="post">
        <h1>Inscription</h1>
        <p class="mess"><?=$erreur?></p>
        <input type="text" name="nom" placeholder="Nom d'utilisateur" required>
        <input type="email" name="mail" placeholder="Adresse mail" required>
        <input type="password" name="mp1" id="mp1" placeholder="Mot de passe" class="mdp1" required>
        <input type="password" name="mp2" id="mp2" placeholder="Confirmer le mot de passe" class="mdp2" required>
        <input type="number" name="num" placeholder="Numro de telephone(numero compte)" min="0000000001" class="num">     
        <input type="submit" name="ins" value="S'inscrire" class="button">
        <p class="textbas"><a href="index.php">Se connecter ? </a></p>
    </form>

<script>
   var num = document.querySelector('.num');
    if (num.length >10) {
        alert(num);
    }
</script>
</body>