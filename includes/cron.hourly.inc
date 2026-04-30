<pre><?php
$count=0;
function check_feed($feed){
	return sql::read("select id from notas where title='{$feed[title]}' and published='{$feed[pubDate]}'",2,"id");
}
function save_feed($feed,$id=0){
	global $count;
	if(check_feed($feed)){ return; }
	$cache=@join('',file($feed["link"]));
	sql::write("insert into notas set
	id_feed={$id},
	title='{$feed[title]}',
	link='{$feed[link]}',
	description='{$feed[description]}',
	published='{$feed[pubDate]}',
	saved=now(),
	cache='".addslashes($cache)."'");
	$count++;
}
function parse($sources){
	foreach($sources as $row){
		$rss = new lastRSS; 
		$rss->cache_dir = './cache'; 
		//$rss->cache_time = 3600; 
		// one hour
		if ($feeds = $rss->get($row[url])){
			foreach($feeds[items] as $feed){
				save_feed($feed,$row[id]);
			}
		}
	}
	sql::write('insert into notas_evolucion set cant='.$count.',fecha=now()');
}
