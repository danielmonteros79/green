<?php

function check_locale(){
	global $sources,$cc;
	if(empty($cc))
		return true;
	foreach($sources as $s)
		if($s[cc] == $cc)
			return $cc;
	return false;
}

function get_locale(){
	$tmp = split(',',$_SERVER["HTTP_ACCEPT_LANGUAGE"]);
	return $tmp[0];
}

function get_lang_code(){
	$tmp = substr($_SERVER["HTTP_ACCEPT_LANGUAGE"],0,5);
	if(strlen($tmp) > 2) {
		$tmp = split("-",$tmp);
		$tmp = $tmp[0];
	}
	return $tmp;
}

function get_country_code(){
	$tmp = substr($_SERVER["HTTP_ACCEPT_LANGUAGE"],0,5);
	if(strlen($tmp) > 2) {
		$tmp = split("-",$tmp);
		$tmp = $tmp[1];
	}
	return $tmp;
}
