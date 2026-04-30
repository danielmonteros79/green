<?php
define( 'FROMROOT', 1);
require_once('../includes/prepend.inc');

$post = $db->read("select p.*, u.* from  ".__tname('post') .  " p
left join " . __tname(user) . " u on u.id = p.user_id 
order by p.posted",0);

function printline($p){
	$timestamp = date_custom('H:i',$p['posted']);
	$message = stripslashes(html_entity_decode($p['message']));
	if($p[user_id] == $_SESSION[gc_user_ID])
		$who = 'me';
	else
		$who = 'other';	

	echo '<div class="said-by-'.$who.'">['.$timestamp."]\t".$p['nick']." &ndash;\t".$message.'</div>'."\n";
}

foreach($post as $p){
	printline($p);
}