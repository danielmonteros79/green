<?php
session_start();
header('Content-Type: text/html; charset=iso-8859-1');
$protocols = array('HTTP/1.1'=>'http://');
$ts = date('Y-m-d H:i:s',time());

$db_pre = 'gc';
function __tname($a){
	global $db_pre;
	return $db_pre.'_'.$a;
}

function p($a){echo '<pre>';print_r($a);}
function get_base_dir(){$s = split('/',$_SERVER['SCRIPT_NAME']);unset($s[count($s)-1]);return join('/',$s);}
function path_reduce(&$x,$times = 0){
	$x = split('/',$x);
	for($i= $times; $i >= 0; $i--)
		unset($x[count($x)-$i]);
	$x = join('/',$x);
}

function date_custom($format, $timestamp, $delimiter1 = '-'){
	$ts = @split(' ',$timestamp);
	$date = @split($delimiter1,$ts[0]);
	$time = @split(':',$ts[1]);
	$mk = mktime($time[0],$time[1],$time[2],$date[1],$date[2],$date[0]);
	return(date($format,$mk));
}


function __refer($a,$b,$c = '{', $d = '}'){
	return preg_replace("/$c(\w+)$d/",$b,$a);
}

$_SERVER['BASE_DIR'] = get_base_dir();
$_SERVER['HTTP_BASE_DIR'] = $protocols[$_SERVER['SERVER_PROTOCOL']] . $_SERVER['HTTP_HOST'] . $_SERVER['BASE_DIR'];
$_SERVER['HTTP_VPARAM'] = str_replace($_SERVER['BASE_DIR'],"",$_SERVER['REQUEST_URI']);
$_SERVER['DOCUMENT_ROOT'] .= $_SERVER['BASE_DIR'];

if(defined( 'FROMROOT' )){
	path_reduce($_SERVER['DOCUMENT_ROOT'],FROMROOT);
}

include_once($_SERVER['DOCUMENT_ROOT'].'/includes/config.inc');
include_once($_SERVER['DOCUMENT_ROOT'].'/includes/class-MySQL.php');
include_once($_SERVER['DOCUMENT_ROOT'].'/includes/locale.inc');

$db =& new MySQL;
$locale = get_locale();
$lcode = get_lang_code();
$ccode = get_country_code();