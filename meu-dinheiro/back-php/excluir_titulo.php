<?php

$idtitulo = $_GET['idtitulo'];

$con = new PDO("mysql:host=localhost;dbname=banco2;charset=utf8", 
"root", ""); 

$sql = "delete from titulo where idtitulo = :idtitulo";
$qry = $con->prepare($sql);
$qry->bindParam(":idtitulo", $idtitulo, PDO::PARAM_STR);
$qry->execute();
