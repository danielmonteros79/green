<?
class MySQL{
	
	function MySQL(){
		$id = $this->connect();
		mysql_query("SET NAMES 'utf8'"); 
		$this->id = $id;
		return $this->id;
	}
	
	function connect($select = true){
		$conn = @mysql_connect(SQL_HOST,SQL_USER,SQL_PWD);
		
		if($select)
			@mysql_select_db(SQL_DB);	
		
		$error = mysql_error();
		
		if($error)			
			die($this->connect_error($error));
		
		return $conn;
	}
	
	function connect_error($error) {
		
		$_err="";
		if(stristr($error,'Access denied')){
			$error_code = 1;
			$error_msg = "Acceso denegado";
			$error_url = 'install/config.php';
			$error_action = "Configurar datos de acceso a base de datos";
		} elseif (stristr($error,'Unknown database')) {
			$error_code = 2;			
			$error_msg = "Base de datos no encontrada";
			$error_url = 'install/database.php';
			$error_action = "Instalar base de datos";
		}
		
		//site_script('util.js','ajax.js');
		// no hay conexion a bbdd
		echo '
<h1>Instalacion Unimercado (BETA) </h1>
<h2 color=red>Error en BBDD (' . $error_code . ') : ' . $error_msg . '</h2>
<div style="background:#eee;padding:.2em;"><a href=javascript:void(0) onclick=go({div:\'dbaccess\',url:\'' . $error_url . '\',pars:{ip:\'' . $_SERVER['REMOTE_ADDR'] . '\',base:\'' . $_SERVER['DOCUMENT_ROOT'] . '\',base_pub:\'' . $_SERVER['HTTP_BASE_DIR'] . '\'}})>[' . $error_action . ']</a></link><div id=dbaccess style="background:#eee;padding:.2em;"></div>';

	}
	
  function read( $query, $type, $field = 0 ){
		$result = @mysql_query($query);
		
    switch($type):

    case 0:
			$fullr = array();
	    while($row = @mysql_fetch_assoc($result))
	    	array_push($fullr,$row);
	    $r = $fullr;
			break;

    case 1:
    	$r = @mysql_fetch_assoc($result);
    	break;

    case 2:
    	if(@mysql_num_rows($result) && @mysql_num_fields($result) > $field)
    		$r = @mysql_result($result,0,$field);
    	else
    		$r = false;
    	break;

 		endswitch;
    return $r;
  }

	// Operaciones INSERT / UPDATE
	function write($query){
		$cmd = strtoupper(substr($query,0,2));
		$result = mysql_query($query);
		if($cmd == "IN" || $cmd == "UP")
			return mysql_insert_id();
		if(mysql_affected_rows())
			return true;
		return $result;
	}
	
	function CreateDatabase($name) {
		sql::write('create database ' . $name . ';');
		sql::write('use ' . $name . ';');
	}
}