<?php 
include('icon.php');
include('connectBDD.php');
$log =$_SESSION['user'];
$req=$bdd->query("SELECT *FROM compte  WHERE name='$log'");
$rec=$req->fetch();
?>
<div>
    <h4>Votre solde</h4>
    <h3><?=$rec['sold']?> Ar</h3>
    <div>
        <h4>Historique </h4>
        <table class="table text-center">
            <thead>
                <tr>
                    <th>transaction</th>
                    <th>montant</th>
                    <th>date</th>
                </tr>
            </thead>
            <tbody>
                <?php 
                $re=$bdd->query("SELECT *FROM transaction WHERE name='$log'");
                while($res=$re->fetch()) {
                    ?>
                    <tr>
                        <th>
                            <h5><?=$res['trans']?></h5>
                        </th>
                        <th>
                            <h5><?=$res['montant']?></h5>
                        </th>
                        <th>
                            <h5><?=$res['date']?></h5>
                        </th>
                    </tr>
                <?php
                }
                
                ?>
            </tbody>
        </table>
    </div>
</div>