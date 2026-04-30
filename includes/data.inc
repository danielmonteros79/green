<?php
include_once $_SERVER['DOCUMENT_ROOT'] . "/includes/config.inc";
include_once $_SERVER['DOCUMENT_ROOT'] . "/libs/class.sql.php";
sql::connect();

// define la estructura principal del rss
function data(){
	data_countries();
	data_items();
}

function getCountryByCode($a){
	global $country_codes;
	$tmp = "";
	foreach($country_codes as $c){
		if($a==$c[ccode]){
			$tmp = $c[country];
			break;
		}
	}
	return $tmp;
}


function data_countries(){
	global $sources,$cc;
	$i =0;
	$tmp = array();
	echo "<script><!--\nC=[\n";
	
	foreach($sources as $f){
		$tmp[] = '["' . $f[cc]	.	'","' . getCountryByCode($f[cc]) . '"]';
		$i++;
	}
	
	$tmp = array_unique($tmp);
	echo join("\n,",$tmp) . "];\n";
	echo "//--></script>";	
}

function data_items(){
	global $sources,$cc;
	//echo count($sources);
	$i =0;
	$tmp = array();
	echo "<script><!--\nD=[\n";

	foreach($sources as $f){
		if($f[cc] != $cc) { continue; }

		$s2 = array();
		foreach($f as $k => $v){
			$s2[] = '"' . $v .'"';
		}		
		$ss[] = '[' . join(",",$s2)	.	']';
		$i++;
	}
	echo @join("\n,",$ss) . "];\n";
	echo "//--></script>";	
}

	


$cc_default = "ar";
$country_codes = sql::read("select * from countries",0);



function checkCC(){
	global $sources,$cc;
	if(empty($cc)) { return true; }
	foreach($sources as $s){
		if($s[cc] == $cc) {	return true;	}	
	}
	return false;
}
function getCC(){
	$tmp = substr($_SERVER["HTTP_ACCEPT_LANGUAGE"],0,5);
	if(strlen($tmp) > 2) {
		$tmp = split("-",$tmp);
		$tmp = $tmp[1];
	}
	return $tmp;
}

$cc = $_GET[cc] ? $_GET[cc] : getCC();
$sources = sql::read("select title, language as lc, country as cc,url,id from feeds",0);
if(!$cc||!checkCC()) { $cc = $cc_default; }
