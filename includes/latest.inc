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

/* 
 * Muestra las ultimas noticias 
 */

$feeds = $db->read( "select * from feeds where feed_ccode = '$ccode' order by feed_rank limit 2",0 );
$sources = array();
$rows = array();

if($feeds)
	foreach($feeds as $f)
		$sources[$f[id]] = $rss->get( $f[feed_source] );
		
if($sources){
	foreach($sources as $source){
		if(empty($source[items]))
			continue;
		foreach($source[items] as $item){
			$rows[] =$item;
		}
	}
}
//var_dump($res);
$countries = $db->read( 'select * from countries',0 );

function do_latest(){
	global $param;
	$z = $param[0];
	switch($z):
		case 'byccode':
			echo 'feeds by ccode';
			break;
		case 'byid':
			break;
		default:
			break;
	endswitch;	
}

rss_print_items( $rows );
//do_latest();
?>

<script>

var nitems = '<?php count($rows);?>';
var _interval,_intervalID;
var i = 0;
function pager(a){
	var opacity = 0;
	_interval = $(a);
	_intervalID = setInterval(
		function(){
			var j = i+3;
			var r = $('item-'+i);
			r.style.display='none';
			var n = $('item-'+j);
			n.style.display='block';
			i++;			
		}
	,3000);
}
pager();
</script>