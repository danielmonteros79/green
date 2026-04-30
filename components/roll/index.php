<?php
define( 'FROMROOT', 2);
require_once('../../includes/prepend.inc');
extract($_POST);

$user = $db->read("select p.user_id, u.nick 
from  ".__tname('post')." p 
left join ".__tname('user')." u on u.id = p.user_id
where p.posted > '".date('Y-m-d H:i:s',($_SESSION[gc_user_started]-100))."'
group by p.user_id",0);

$post = $db->read("select p.*, u.* from  ".__tname('post') .  " p
left join " . __tname(user) . " u on u.id = p.user_id 
where p.posted > '".date('Y-m-d H:i:s',$_SESSION[gc_user_started])."'
order by p.posted desc",0);

function printroll($p){
	$timestamp = date_custom('H:i',$p['posted']);
	$message = stripslashes(html_entity_decode($p['message']));
	
	if($p[user_id] == $_SESSION[gc_user_ID])
		$who = 'me';
	else
		$who = 'other';	

	echo '<div class="said-by-'.$who.'">['.$timestamp."]\t".$p['nick']." &ndash;\t".$message.'</div>'."\n";
}

function printuser($u){
	//$timestamp = date_custom('H:i',$p['posted']);
	echo '<div class="user">'.$u[nick]."</div>"."\n";
}

echo '<div id="chat">';
foreach($post as $row){
	printroll($row);
}
echo '</div>';

echo '<div id="user-list">';
foreach($user as $row){
	printuser($row);
}
echo '</div>';