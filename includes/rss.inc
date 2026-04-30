<?php
include_once ('includes/class-rss.php');

$rss = new lastRSS; 
$rss->cache_dir = './cache'; 
$rss->cache_time = 3600; // one hour


function rss_print_items( $rows, $show = 3 ){
	if(empty($rows)) return;
	//p($items);
	$template = @join('',file( 'templates/item.php' ));
	for($i=0; $i < count($rows); $i++){
		$display = $show > $i ? 'block' : 'none';
		$row = $rows[$i];
		$div = '';
		$div = eregi_replace("{id}", "$i", $template);
		$div = eregi_replace("{display}", "$display", $div);
		$div = eregi_replace("{pubDate}", "$row[pubDate]", $div);
		$div = eregi_replace("{title}", "$row[title]", $div);
		$div = eregi_replace("{link}", "$row[link]", $div);		
		$div = eregi_replace("{description}", "$row[description]", $div);		
		echo utf8_encode($div);
	}
}

function rss_feed_lang($date){
	$date=str_replace("Monday","Lunes",$date);
	$date=str_replace("Tuesday","Martes",$date);		
	$date=str_replace("Wednesday","Mi&eacute;rcoles",$date);		
	$date=str_replace("Thursday","Jueves",$date);		
	$date=str_replace("Friday","Viernes",$date);		
	$date=str_replace("Saturday","S&aacute;bado",$date);		
	$date=str_replace("Sunday","Domingo",$date);		

	$date=str_replace("January","Enero",$date);
	$date=str_replace("February","Febrero",$date);		
	$date=str_replace("March","Marzo",$date);		
	$date=str_replace("April","Abril",$date);		
	$date=str_replace("May","Mayo",$date);		
	$date=str_replace("June","Junio",$date);		
	$date=str_replace("July","Julio",$date);		
	$date=str_replace("August","Agosto",$date);		
	$date=str_replace("September","Septiembre",$date);		
	$date=str_replace("October","Octubre",$date);		
	$date=str_replace("November","Noviembre",$date);		
	$date=str_replace("December","Diciembre",$date);							

	$date=str_replace("Mon","Lun",$date);
	$date=str_replace("Tue","Mar",$date);
	$date=str_replace("Wed","Mie",$date);
	$date=str_replace("Thu","Jue",$date);
	$date=str_replace("Fri","Vie",$date);				
	$date=str_replace("Sat","Sab",$date);
	$date=str_replace("Sun","Dom",$date);		
	
	$date=str_replace("Jan","Ene",$date);
	$date=str_replace("Apr","Abr",$date);		
	$date=str_replace("Aug","Ago",$date);		
	$date=str_replace("Dec","Dic",$date);		

	return $date;
}

function rss_feed_time_diff($time1, $time2) {
	$time_diff = strtotime($time2) - strtotime($time1);
	$hours = floor($time_diff / 3600);
	$minutes = floor(($time_diff % 3600) / 60);
	//$minutes = sprintf("%02d",floor(($time_diff % 3600) / 60));
	
	$tmp = "";
	if($hours < 1) {
		$s = $minutes > 1 ? "s" : "";
		$tmp = "hace {$minutes} minuto{$s}";
	} elseif($hours >= 1 && $hours < 24) {
		$s = $hours > 1 ? "s" : "";		
		$tmp = "hace {$hours} hora{$s}";
	} elseif($hours >= 24 && $hours < 48){
		$tmp = "hace 1 d&iacute;a";
	} elseif($hours >= 48 && $hours < 72){
		$tmp = "hace 2 d&iacute;as";
	}
	return("$tmp");
}

function rss_feed_time($time,$format) {
	$t1 = split("-",$time);
	$time1 = strtotime($t1[0]);
	return rss_feed_lang(date($format,$time1));
}

// (bubble)
function rss_feed_sort(&$data, $key) {
  for ($i = count($data) - 1; $i >= 0; $i--) {
    $swapped = false;
    for ($j = 0; $j < $i; $j++){
			if ($data[$j]->$key > $data[$j + 1]->$key){
				$tmp = $data[$j];
				$data[$j] = $data[$j + 1];       
				$data[$j + 1] = $tmp;
				$swapped = true;
			}
    }
    if (!$swapped){
    	return;
    }
  }
}	

function rss_feed_clean($rlink){
	$link = str_replace("<![CDATA[","",$rlink);
	$link = str_replace("]]>","",$link);
	return $link;
}

function rss_feed($feed) {
	global $rss;
	var_dump($rss);
	if ($rs = $rss->get($feed)) {
		$encoding = "utf-8";
		$built="";
		$title="";
		$description="";
		$copyright="";		
		$link = "";
		
		if($rs[encoding])
			$encoding = $rs[encoding];
		if($rs[lastBuildDate])
			$built = rss_feed_time($rs[lastBuildDate],'l d F H:i');
		if($rs[title]) 
			$title = trim($rs[title]);
		if($rs[copyright]) 
			$copyright = ', ' . trim(html_entity_decode($rs[copyright]));
			
		//if($rs[description]) { $description = ', ' . trim($rs[description]); }
		
		if($built) 
			$built = '<div>'	.	$built . '</div>';
		if($title) 
			$title = '<div>'	.	$title	. $description . $copyright . '</div>';

		rss_feed_sort($rs[items],'pubDate');	
		header('Content-Type: text/html; charset=' . $encoding);
		echo '<div style="display:none;">' . count($rs[items]) . '</div><div class=ghead>';
		if(count($rs[items])){
			echo'<div class=gtimerl><a href=javascript:void(0) onclick=q1()>Cancelar</a></div><div class=gtimer>&nbsp;</div>';
		}
		echo '<div class=glink><a href=javascript:void(0) onclick=qr()>Actualizar</a></div>';
		
		if(count($rs[items])){
			echo '<div class=glink><a href=javascript:void(0) onclick=qx(1)>Siguiente</a></div><div class=glink><a href=javascript:void(0) onclick=qx(-1)>Anterior</a></div>';
		}
		
		echo '<div class=hnote>' . $title . $built .'</div></div>';
		
		if($rs[items]){
			echo '<div class=items>';
			$i=0;
			foreach($rs[items] as $i => $r){
				if(!strlen($r[title])) { continue; }
				$fixclass=$i==0?' style="border-top:1px solid #c7c7c7;"':"";
				$rlink = rss_feed_clean($r[link]);
				echo '<div class=item id="' . $rlink . '"'.$fixclass.'><div class=ttle onclick="return qz(this.parentNode)" >'. html_entity_decode($r[title]) . "\t<span class=note>" . rss_feed_time_diff($r[pubDate],date("r",time())) . "</span>\t<span class=note><a href=\"" . $rlink . '" title="Leer noticia completa (nueva ventana)"><img src='.$_SERVER['HTTP_BASE_DIR'].'/images/external.png width=10px height=10px border=0></a></span></div><div class=desc><div class=note>'.rss_feed_lang($r[pubDate]) . '</div><div>'.html_entity_decode($r[description]) . "\t" . '<span class=note><a href="' . $rlink . '" title="' . $r[pubDate] . '">Leer Noticia Completa</a></span></div></div></div><div class=cleaner></div>';
				$i++;
			}
			echo '<div style="text-align:center;border-top:1px solid #bbcced;padding:.3em;">&copy;2007 Kleus <strong>~</strong> Te resulta &uacute;til la herramienta ? <a href=javascript:void(0) onclick=um(this)>Deja tu comentario</a></div><br><br><br><br><br><br><br><br><br><br><br><br><br><br><br><br><br><br><br><br><br><br><br><br><br><br><br><br><br><br><br><br><br><br><br><br><br><br><br><br><br><br><br><br><br><br><br><br><br><br><br><br><br></div>';
		}
	}	else {
		echo '<div class=hnote><div style="display:none;">!</div><div class=glink><a href=javascript:void(0) onclick=qr()>Actualizar</a></div>';		
	}
}

function rss_make_image($filepath,$w,$link = '', $title= '') {
	$title = strlen($title) ? ' title="' . $title . '"' : '';
	return '<img src="' . $_SERVER['HTTP_BASE_DIR'] . '/images/?u=' . $filepath . '&w=' . $w . '&h=' . $w . '"' . $title . '>';
}