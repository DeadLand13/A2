<?php

$categoria = $_GET['categoria'];
$descricao = $_GET['descricao'];
$vencimento = $_GET['vencimento'];
$valor = $_GET['valor'];

$con = new PDO("mysql:host=localhost;dbname=banco2;charset=utf8", 
"root", ""); 

$sql = "insert into titulo (categoria, descricao, vencimento, valor) 
        values (:categoria, :descricao, :vencimento, :valor)";
$qry = $con->prepare($sql);
$qry->bindParam(":categoria", $categoria, PDO::PARAM_STR);
$qry->bindParam(":descricao", $descricao, PDO::PARAM_STR);
$qry->bindParam(":vencimento", $vencimento, PDO::PARAM_STR);
$qry->bindParam(":valor", $valor, PDO::PARAM_STR);
$qry->execute();
