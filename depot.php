
<div>
    <h1>Recharger votre compte grace a nos divers services  </h1>
</div>

<div class="trans text-center">
    <h3 id="titre" >Recharge</h3>
    <form action="" method="post" >
        <input type="number" name="depot" placeholder="Montant (Ar)" max="1000000" min="1"><br>
        <button type="submit" class="btn btn-success col-6" name="recharge"><svg class="bi" ><use xlink:href="#circle-dollar-to-slot"></use></svg>Recharger</button>
    </form>
</div>
<?php
if (session_status() == PHP_SESSION_NONE) {
    session_start();
    }
    $log=$_SESSION['user'];
    $trans="Recharge";
    $mot=@$_POST['depot'];
if(isset($mot) ) {
    $req=$bdd->query("INSERT INTO transaction (name,trans,montant,date) VALUES('$log','$trans','$mot',NOW()) ");
    $rec=$bdd->query("SELECT * FROM compte WHERE name='$log'");
    $rek=$rec->fetch();
    $s=$rek['sold']+$mot;
    $rex=$bdd->query("UPDATE compte SET sold=$s WHERE name='$log'");
    
}
?>