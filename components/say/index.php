<?php
define( 'FROMROOT', 2);
require_once('../../includes/prepend.inc');
extract($_POST);

$ip = $_SERVER['REMOTE_ADDR'];
$message = mysql_real_escape_string(htmlentities($message));
//$message = htmlentities($message);

$id = $db->write("insert into ".__tname('post')." set
user_id = $user_id,
message = '$message',
ip = '$ip',
posted = '$ts'");

if($id) {
	//echo $id;
}else{
	echo 'db error';
}