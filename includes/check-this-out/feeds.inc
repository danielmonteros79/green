<?php

// define la estructura principal del rss
function feeds(){
	feeds_countries();
	feeds_items();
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


function feeds_countries(){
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

function feeds_items(){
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

