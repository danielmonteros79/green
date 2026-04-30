<?php
require_once('includes/prepend.inc');

function join2chat(){
	global $db,$ts;
	
	if(isset($_SESSION[gc_user_ID]))
		return;
		
	extract($_GET);

	$user_id = $db->write("insert into " . __tname('user') . " set
	nick = '$nick',
	joined = '$ts'"); 
	
	if(!$user_id)
		echo 'troubles with db';
	else
		$_SESSION[gc_user_ID] = $user_id;
		
}

if(isset($_GET[action])){
	
	switch($_GET[action]) :
	
	case 'join' :
			join2chat();	break;
			
	endswitch;
	
}
?>
<html>
<head>
<title>GreenChat BETA</title>
<meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1" />
<link href="<?php echo $_SERVER['HTTP_BASE_DIR']; ?>/favicon.ico" rel="shortcut icon">
<script language="javascript" type="text/javascript" src="scripts/ajax.js"></script>
<style>
body, input {
	font-family: monospace,tahoma,arial;
	font-size: 12px;	
}
.wrap{
	display: block;
}
.logo-small {
	height: 55px;
	background: url(intls/gc-logo-small.gif) no-repeat;
}
.logo-med {
	height: 110px;
	background: url(intls/gc-logo-medium.gif) no-repeat;
}
.selectit {
	padding: .3em;
	font-size: 150%;
	background: #eee;
}
.legal{
	margin: 1em 0em;
	border-top: 1px solid #036;
	font-size:11px;
	text-align: center;
}
.entry{
	padding:0em 0em 0em .8em;
}
.roll-wrap {
	background: url(intls/bg-roll.jpg) no-repeat;
	padding:1em .3em 2em .6em;
}
#roll{
	position: relative;
	overflow: auto;
	padding: 5px;
	margin-bottom: .5em;
	font-size: 100%;
	width: 493px;
	height: 290px;
}
#right{
	display: inline;
	float: right;
}
#users-online{
}
#say{
	width: 300px;
	height: 24px;
}
#say-multiline{
	height: 6em;
}
.said-by-me{
	color: blue;
}
.said-by-other{
}
</style>
<script>
var basepath = '<?php echo $_SERVER['HTTP_BASE_DIR'];?>';
</script>
</head>
<body>

<?php if($_SESSION[gc_user_ID]) : ?>

<script><!-- 
var user_ID = '<?php echo $_SESSION[gc_user_ID];?>';
String.prototype.trim = function() { return this.replace(/^\s+|\s+$/, ''); };
function ajxmod(a,b,c){
	return(xx({div:a,url:'/'+a+'/',pars:b,callback:c}));
}
function scroll2end(){
	var roll = $('roll');
	roll.scrollTop = roll.scrollHeight;
}
function saymod(){
	// views
	switch(view){
		case 'A':
			break;
	}
}
function say(){
	var say = $('says');
	var value = say.value;
	value = value.trim();
	var text = value;	
	say.value = text;
	if(!text.length) return;
	say.value = '';
	say.focus();
	ajxmod('say',{user_id:user_ID,message:text},scroll2end);
	scroll2end();	
	restart();
}
function roll(){
	ajxmod('roll',null,scroll2end);
}
function restart(){
	window.setTimeout("roll()",100);
}
function start(){
	roll();
	window.setInterval("roll()",8000);
	$('say').focus();
}
window.onload = start;
document.onkeydown = hk;
//-->
</script>	

<div class="logo-small"></div>

<div class="wrap">

	<div id="right">

		<div id="users-online">

		<ul>	
			<li>pepe</li>
			<li>Guille</li>
			<li>e</li>
			<li>G-Fra</li>
		</ul>			

		</div>

	</div>	

	<div class="roll-wrap">
		<div id="roll">Cargando ...</div>
	</div>	

	<div class="entry">

		<input id="says" name="says" type="text" size=60 maxlength=2048>
		<!--textarea id="say" name="say"></textarea-->
		<input id="chatbutton" type="button" value="Chat" onclick="say(this)">

	</div>

	<div id="say"></div>
	
</div>	

<?php else : ?>

<script><!-- 
	
var user_ID = '<?php echo $_SESSION[gc_user_ID];?>';

function joinchat(a,b){
	location.href = location.href;
}

</script>

<div class="logo-med"></div>

<div class="wrap">
	
	<br style="clear:both">
	<form name="join" action="" method="GET">
	<input type="hidden" name="action" value="join">
	
	<div class="entry">
	
		<label class="selectit" for="radioA"><input id="radioA" type="radio" name="mode" value="A" checked>&nbsp; Gr&aacute;fico</label>
		<label class="selectit" for="radioB"><input id="radioB" type="radio" name="mode" value="B">&nbsp; S&oacute;lo texto</label>
		
		<br style="clear:both">
		<br style="clear:both">	
		
		<big>Ingres&aacute; tu nick para chatear</big>
		
		<br style="clear:both">
		
		<input id="nick" name="nick" type="text" size=15 maxlength=255>
		<input id="joinbutton" type="button" value="Join" onclick="joinchat(this)">
	
	</div>

</div>	

<?php endif; ?>

<div class="legal">&copy;2008 Kleus</div>

</body>
<html>