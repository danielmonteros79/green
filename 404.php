<?php
session_start();
//header('Content-Type: text/html; charset=utf-8');

include_once ('includes/common-functions.inc');
include_once ('includes/404-functions.inc');

$path_from_root  =array('linco2');
$beans_dir = 'beans';
$A = split('/',$_SERVER['HTTP_VPARAM']);
build($A);
clean($A);
$bean = $A[0];
unset($A[0]);
$param = $A;
clean($param);
// chequeo si la accion no es un metodo valido
if(is_bean($bean))
	die(do_bean($bean));
		
// a esta altura la accion no es un metodo valido
?>
<html>
<head>
<title>Documento no encontrado</title>
</head>
<body>
El documento: <b><?=$_SERVER['REQUEST_URI'];?></b> no ha sido encontrado en nuestro 
servidor.
<!--
Recordemos que IE no muestra las paginas de error salvo que sean mayores a 512 bytes
xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx
xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx
xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx
xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx
xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx
xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx
-->
</body>
</html>



