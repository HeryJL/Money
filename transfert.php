<div>
    <h1>Envoyer de l'argent n'importe ou dans le monde d'un simple geste </h1>
</div>
<div class="trans text-center">
    <h3 id="titre" >Transfert </h3>
    <form action="" method="post" >
        <input type="text" name="cart" placeholder="Numero du destinataire" required><br>
        <input type="number" name="montant" placeholder="Montant du transfert (Ar)" required><br>
        <button type="submit" class="btn btn-success col-6" name="envoyer"><svg class="bi" ><use xlink:href="#money-bill-transfer"></use></svg><span>Envoyer</span></button>
    </form>
</div>
<?php 
if (session_status() == PHP_SESSION_NONE) {
    session_start();
    }
include('connectBDD.php');
@$log = $_SESSION['user'];
@$cart=$_POST['cart'];
@$arg=$_POST['montant'];
$trans="Transfert";
$mont=-$arg;
if(isset($cart) && isset($arg)) {
   // $req=$bdd->query("INSERT INTO transaction (name,trans,montant,date) VALUES('$log','$trans','$mont',NOW()) ");
    $rec=$bdd->query("SELECT * FROM compte WHERE name='$log'");
    $rek=$rec->fetch();
    $s=$rek['sold']-$arg;
    if($s<0){
        ?>
        <h4>Sold insuffisant pour effectuer le transfert</h4>
        
        <?php
    }
    else {
        $rex=$bdd->query("UPDATE compte SET sold=$s WHERE name='$log'");
        $rec=$bdd->query("SELECT *from compte WHERE numero='$cart'");
        $re=$rec->fetch();
        $m=$re['sold']+$arg;
        $res=$bdd->query("UPDATE compte SET sold=$m WHERE numero='$cart'");
        $req=$bdd->query("INSERT INTO transaction (name,trans,montant,date) VALUES('$log','$trans','$mont',NOW()) ");
    }
   
}


?>