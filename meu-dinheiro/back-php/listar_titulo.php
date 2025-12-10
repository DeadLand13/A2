<?php

$con = new PDO("mysql:host=localhost;dbname=banco2;charset=utf8", 
"root", ""); 

$sql = "select * from titulo order by idtitulo desc";
$qry = $con->prepare($sql);
$qry->execute();

$registros = $qry->fetchAll(PDO::FETCH_OBJ);
echo json_encode($registros);

//$nr = $qry->rowCount();
//echo $nr;
