<?php
try {
    $bdd=new PDO ('mysql:host=localhost;dbname=user','root','');
}
catch  (Exception $e){
    die ('Erreur;'. $e->getMessage());
}

?>