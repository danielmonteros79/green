<?php
TimerStart();
function clean($data){$replace1=array("<![CDATA[","<![[CDATA","]]");$replace2=array("","","");return str_replace($replace1, $replace2, $data);}
function myTime(){$loc1=microtime();$loc2=(double)substr(strrchr($loc1,' '),1);$loc3=(double)substr($loc1,1,strpos($loc1,' '));$loc2=(double)$loc2+$loc3;return $loc2;} 
function remark($str1,$str2){
	$tmp="";
	if(empty($str2))return $tmp;
	if(is_array($str2)){
		foreach($str2 as $str){
			$tmp.=eregi_replace($str,"<b>\\0</b>",$str1);
		}
	} else {
		$tmp.=eregi_replace($str2,"<b>\\0</b>",$str1);
	}
	return $tmp;
}
function TimerStart(){GLOBAL $_SESSION;$_SESSION['TTime']=myTime();} 
function TimerStop($parDisp=FALSE){GLOBAL $_SESSION;	$locTime=myTime()-$_SESSION['TTime'];if($locTime<0)$locTime=1.0+$locTime;$locTime=round(1000.0*$locTime,5);if($parDisp) echo " <CENTER><font size=-2>page generated in $locTime milliseconds</font></CENTER>";return($locTime); }
include_once "../includes/prepend.inc";
include_once "../includes/config.inc";
include_once "../libs/class.sql.php";
$db = sql::connect();
$q = trim($_GET[q]);
$search_patter_empty = !strlen($q);
if($search_patter_empty){
	header("Location: ./");
	exit;
}

$ws=$q;
$clause_1st = "notas.title like '%{$q}%' or notas.description like '%{$q}%'";

function qs($a){
	$tmp = split(" ",$a);
	$tmp2=array();
	foreach($tmp as $k => $v){
		if(!strlen($v)) continue;
		$tmp2[]= $v;
	}
	return $tmp2;
}
if(eregi(' ',$q)){
	$ws = qs($q);
	$clause=array();
	foreach($ws as $w){
		$a = trim($w);
		if(!strlen($a)){
			continue;
		}
		$clause[] = "(notas.title like '%{$a}%' or notas.description like '%{$a}%')";
	}
	$clauses = " or " . join(" or ",$clause);
}

$where = "{$clause_1st} {$clauses}";
$start = $_GET[start] ? intval($_GET[start]) : 0 ;
$offset = 10;
$total = sql::read("select count(id) as total from notas where {$where}",2,"total");
$rows = sql::read("select 
notas.title,notas.description,notas.link,notas.saved,feeds.title as publisher,countries.country
from notas 
left join feeds on feeds.id = notas.id_feed
left join countries on countries.ccode = feeds.country
where {$where} order by notas.id desc limit {$start},{$offset}",0);
$left = $start ? $start : $start + 1;
$right = count($rows) + $start;
$timeused = TimerStop(FALSE);
$querytime=sprintf("%01.2f",($timeused/1000));
if($querytime == 0) {
	$querytime = 0.01;
}

$wq = is_array($ws) ? join(" ",$ws) : $ws;
sql::write("insert into buscador set
q = '{$wq}',
rcount = '{$total}',
querytime = {$querytime},
start = {$start},
ip = '{$_SERVER[REMOTE_ADDR]}',
language = '{$_SERVER[HTTP_ACCEPT_LANGUAGE]}',
agent = '{$_SERVER[HTTP_USER_AGENT]}',
fecha = now()");

?>
<html>
<head>
<meta http-equiv=content-type content="text/html; charset=iso-8859-1">
<title>Linco</title>
<style>
body,td,a,p,.h{font-family:arial,sans-serif;font-size:12px;}
.h{font-size:20px}
.h{color:#3366cc}
.q{color:#00c}
.ts td{padding:.1em .2em 1.2em 0em}
.ts{border-collapse:collapse}
.rs{float:right;padding:.3em .8em;}
.nv{font-weight:bold;}
.nav{padding:.3em .5em;text-align:center;}
.nr{padding:.8em 0em 0em 0em;font-size:14px;}
.bar{background:#b5edbc;border-top:1px solid #363;padding:0em .2em;}
.title a{font-size:16px;}
.desc{color:black;width:50%;}
.published{color:green;}
.link{color:green;}
</style>
</head>
<body bgcolor=#ffffff text=#000000 link=#0000cc vlink=#551a8b alink=#ff0000 topmargin=3 marginheight=3 onload="return document.f.q.focus();">
<form action="" method="GET" name="f">
<table><tr>
	<td><img src=../intls/linco-logo-small.png border=0></td>
	<td>&nbsp;&nbsp;&nbsp;&nbsp;<input type=text maxlength=2048 size=55 name=q value="<?php echo $q; ?>"></td>
	<td><input type=submit value=Buscar></td>
</tr>	
</table>
<div class="rs">Resultados <b><?php echo $left; ?> - <?php echo $right; ?></b> de <b><?php echo $total;?></b> de <b><?php echo $q;?></b> (<b><?php echo $querytime;?></b> segundos)</div>
<div class="bar"><font size=4><b>Noticias</b></font></div>
</form>
<?php
if(!count($rows)){
	echo '<div class=nr>Su búsqueda - <b>'.$q.'</b> - no produjo ningún documento.<br><br>Sugerencias:
		<ul>
    <li>Asegúrese de que todas las palabras estén escritas correctamente.</li>
    <li>Intente usar otras palabras.</li>
    <li>Intente usar palabras más generales.</li>
    </ul></div>';
} else {
	$prev = ($start-$offset)==0?"":"&start=".($start-$offset);
	$bprev="";
	$bnext="";
	$nav="";
	if($start){ 
		$bprev = '<span class=nv><a href='.$_SERVER['HTTP_BASE_DIR'].'/search.php?q='.urlencode($q).$prev.'>&laquo; Anterior</a></span>&nbsp;&nbsp;&nbsp;&nbsp;'; 
	}

	if($total > $right) { 
		$bnext = '<span class=nv><a href='.$_SERVER['HTTP_BASE_DIR'].'/search.php?q='.urlencode($q).'&start='.($start+$offset).'>Siguiente &raquo;</a></span>'; 
	}
	
	if($bprev||$bnext){
		$nav = '<div class=nav>'.$bprev.$bnext.'</div>';
	}
	
	if($nav){
		//echo $nav;
	}

	echo '<table border=0 cellspacing=0 cellpadding=4 class=ts width=100%>';
	foreach($rows as $row){
		$publisher = $row[publisher];
		$country = $row[country] ? ' (' . $row[country] . ')' : '';
		$title = clean(trim($row[title]));
		$title = strlen($title)? $title : "Sin t&iacute;tulo";
		echo '<tr><td>
		<div class=title><a href="'.$row[link].'" target="_new">'.remark($title,$ws).'</a>&nbsp;&nbsp;<span class=published><b>'.$publisher.$country.'</b></span></div>
		<div class=published>'.$row[saved].'</div>
		<div class=desc>'.remark(clean($row[description]),$ws).'</div>
		<div class=link>'.remark($row[link],$ws).'</div>
		<td></tr>';
	}

	echo '</table>';

	if($nav){
		echo $nav;
	}
}
?>
<br clear=all />
<div class="bar" align=center style="padding:.2em;"><a href=/about.html>Acerca de Linco</a></div>
<br clear=all />
<div align=center>&copy;2007 Linco</div>
</body>
</html>