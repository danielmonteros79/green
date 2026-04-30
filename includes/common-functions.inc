<?php
$protocols = array('HTTP/1.1'=>'http://');
function p($a){echo '<pre>';print_r($a);}
function get_base_dir(){$s = split('/',$_SERVER['SCRIPT_NAME']);unset($s[count($s)-1]);return join('/',$s);}
function __refer($a,$b,$c = '{', $d = '}'){
	return preg_replace("/$c(\w+)$d/",$b,$a);
}
$_SERVER['BASE_DIR'] = get_base_dir();
$_SERVER['HTTP_BASE_DIR'] = $protocols[$_SERVER['SERVER_PROTOCOL']] . $_SERVER['HTTP_HOST'] . $_SERVER['BASE_DIR'];
$_SERVER['HTTP_VPARAM'] = str_replace($_SERVER['BASE_DIR'],"",$_SERVER['REQUEST_URI']);