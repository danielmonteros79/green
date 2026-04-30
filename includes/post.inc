<?php
function valid_email($address){
  if (ereg('^[a-zA-Z0-9]+@[a-zA-Z0-9-]+.[a-zA-Z0-9]+$', $address)){    return true;}
  else {    return false;}
}

session_start();
if(!$_POST){ exit; }
include_once $_SERVER['DOCUMENT_ROOT'] . '/includes/config.inc';
include_once $_SERVER['DOCUMENT_ROOT'] . '/libs/class.sql.php';
$conn = sql::connect();

echo '<style><!--
.zclear{color:green;}
//-->
</style>
<script><!--
function za(a,b){
	top.$(\''	.	$_POST[icmd]	.	'_response\').style.display="block";
	top.$(\''	.	$_POST[icmd]	.	'_response\').innerHTML=b+" <a href=javascript:void(0) onclick=this.parentNode.style.display=\'none\' class=zclear>Aceptar</a>";
}
function zc(a){
	top.$(a).style.display="none";
}
//-->
</script>
<script><!--'."\n";
switch($_POST[icmd]){
	case 'comentarios':
		echo 'zc(\'' . $_POST[icmd] . '_response\');'."\n";
		if(!trim($_POST[nom])){	
			$result = 'Por favor, ingres&aacute; tu nombre';	
		} elseif(!trim($_POST[email])){						
			$result = 'Por favor, ingres&aacute; tu mail';	
		} elseif(!valid_email($_POST[email])){		
			$result = 'Por favor, verific&aacute; tu email';
		} else {
			sql::write("insert into comentarios set nombre='{$_POST[nom]}',email='{$_POST[email]}',comentario='{$_POST[com]}',fecha=now()");
			$title = "Nuevo comentario para Noticer";
			$body = $_POST[nom] . "(" . $_POST[email] . ")" . " dice:\n\n"	.	$_POST[com] . "\n\nIP: ". $_SERVER['REMOTE_ADDR'] ."\nAgent: " . $_SERVER['HTTP_USER_AGENT'];
			mail(ADM_NOTIF_NAME . '<' . ADM_NOTIF_EMAIL . '>',$title,$body);
			$result = '<h1>Gracias por comunicarte!</h1><br><br>Te mantendremos informado acerca de las nuevas caracteristicas y novedades de <strong>Noticer</strong><br><br>-El <strong>equipo Kleus</strong>';
			echo 'top.$(\'' . $_POST[icmd] . '\').innerHTML = "' . $result . '";</script>';
			break;
		}
		echo 'za(\'' . $_POST[icmd] . '_response\',\'' . $result . '\');
//-->
</script>';
		break;
}
?>
