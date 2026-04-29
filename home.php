<?php if (session_status() == PHP_SESSION_NONE) {
  session_start();
  }
include('icon.php');
include ('connectBDD.php');
$login=$_SESSION['user'];
$rec=$bdd->query("SELECT * FROM transaction  WHERE name= '$login' ORDER BY id DESC LIMIT 0,1  ");
$req=$rec->fetch();
?>
<div class="head col-md-6">
  <h5>Vos derniers transactions</h5>
  <div class="info"> 
    <div>
      <h6>Action</h6>
      <h5><?=$req['trans']?></h5>
    </div>
    <div>
      <h6><?=$req['montant']?> AR</h6>
      <h6><?=$req['date']?></h6>
    </div>
  </div>   
</div >
<div class="body text-center">
  <div class="service">
    <a href="money.php?id=transfert">
      <svg class="ico" ><use xlink:href="#money-bill-transfer"></use></svg>
      <h3>Transfert</h3>
    </a>
  </div>
  <div class="service ">
    <a href="money.php?id=depot">
      <svg class="ico" ><use xlink:href="#circle-dollar-to-slot"></use></svg>
      <h3>Depot</h3>
    </a>
  </div>
  
</div>
