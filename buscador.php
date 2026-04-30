<?php

include_once "includes/prepend.inc";
include_once "includes/config.inc";
include_once "libs/class.sql.php";
$db = sql::connect();

function tabla($title,$data,$rows=array()){
	if(!$data)	return "";
	$t='<h2>' .  $title . '</h2><table cellpadding=3 cellspacing=1 border=1 width=100% style="font-size:x-small;"><tr>';	
	
	if(!empty($rows)){
		foreach($rows as $c){
			$t.="<th>{$c}</th>";
		}
	} else {
		foreach($data[0] as $k=>$r){		
			$t.="<th>{$k}</th>";
		}
	}
	$t.="</tr>";
	foreach($data as $row){
		$t.="<tr>";		
		foreach($row as $k=>$r){		
			//if(!$rows[$k])continue;
			$t.="<td>{$r}</td>";
		}
		$t.="</tr>";				
	}
	$t.="</table>";
	return $t;
}

$rows = sql::read("select * from buscador",0);

// construyo las fechas
$dates = array();
foreach($rows as $row){
	//echo date('Y m d',$row[fecha])."<br>";
	//echo $row[q]."<br>";
}

if(!$rows) echo "No rows";
else echo tabla("Busquedas",$rows);



