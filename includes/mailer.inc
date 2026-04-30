<?php
function mailer_imagelist($a){
	$tmp="";
	foreach($a as $row){
		$tmp .= mailer_link($row[titulo]);
	}
	return $tmp;
}
function mailer_link($a){
	return('<table><tr><td><img src='.$a.'></td></tr></table>');
}
?>