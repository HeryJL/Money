
<?php 
if (session_status() == PHP_SESSION_NONE) {
  session_start();
  }
  if($_SESSION['user'] =="" ) {
    header('location:index.php');
}
include('icon.php');

?><nav class="navbar navbar-expand-lg navbar-light fixed-top bg-light">
  <div class="container-fluid">
    <a class="navbar-brand" href="money.php?id=home">Money-ko</a>
    
    <button class="navbar-toggler menu" type="button" data-bs-toggle="collapse" data-bs-target="#navbarCollapse" aria-controls="navbarCollapse" aria-expanded="false" aria-label="Toggle navigation">
      <svg  class="bars" viewBox="0 0 448 512">
        <path d="M0 96C0 78.3 14.3 64 32 64H416c17.7 0 32 14.3 32 32s-14.3 32-32 32H32C14.3 128 0 113.7 0 96zM0 256c0-17.7 14.3-32 32-32H416c17.7 0 32 14.3 32 32s-14.3 32-32 32H32c-17.7 0-32-14.3-32-32zM448 416c0 17.7-14.3 32-32 32H32c-17.7 0-32-14.3-32-32s14.3-32 32-32H416c17.7 0 32 14.3 32 32z"/>
      </svg>
  </button>
    <div class="collapse navbar-collapse" id="navbarCollapse">
      <ul class="navbar-nav me-auto mb-2 mb-md-0">
        <li class="nav-item">
          <a class="nav-link active" aria-current="page" href="money.php?id=home"><svg class="bi" ><use xlink:href="#house"></use></svg>Accueil</a>
        </li>
        <li class="nav-item user">
          <a class="nav-link" href="money.php?id=compte"><svg class="bi" ><use xlink:href="#circle-user"></use></svg>
          <?=$_SESSION['user']?></a>
        </li>
        <li class="nav-item">
   
         <a  class="nav-link" href="" data-bs-toggle="modal" data-bs-target="#sortir" name="exit">
          <svg class="bi" ><use xlink:href="#door-open"></use></svg>
         Sortir
          </a>
        </li>
      </ul>
    </div>
  </div>
</nav>

<div class="modal fade" id="sortir" role="dialog" aria-labelledby="titrexit" aria-hidden="true">
<form action="" method="post">
  <div class="modal-dialog" role="document">
    <div class="modal-content">
      <div class="modal-header">
        <h5 class="modal-title" id="titrexit"></h5>
      </div>
      <div class="modal-body">
      <h4>Voulez-vous vraiment sortir ?</h4>
      </div>
      <div class="modal-footer">
        <button class="btn btn-secondary" type="button" data-bs-dismiss="modal">Non</button>
        <button  class="btn btn-primary" name="log"><a href="deconnexion.php">Oui</a></button>
      </div>
    </div>
  </div>
  </form>
</div>   