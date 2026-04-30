<?php
function clean(&$a){$a = array_values(array_filter($a));}
function build(&$a){global $path_from_root;for($i=0; $i < count($a); $i++){if(in_array($a[$i],$path_from_root)){unset($a[$i]);continue;	}}}
function do_bean($a){global $beans_dir;include_once ( $beans_dir.'/'.$a.'.php' );}
function is_bean($a){
	global $beans_dir;
	$bean_file = $beans_dir.'/'.$a.'.php';
	return(file_exists($bean_file));
}
