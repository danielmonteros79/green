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
		die('troubles with db');

	$_SESSION[gc_user_ID] = $user_id;
	$_SESSION[gc_user_started] = time();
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
	font-size: 110%;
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
	padding:.8em .2em 2em .6em;
}
#roll{
	display: block;
	width: 100%;
	height: 300px;
}
#chat{
	float: left;	
	overflow: auto;
	padding: 5px;
	font-size: 100%;
	width: 496px;
	height: 292px;
}
* html #chat{
	width: 506px;
	height: 302px;	
}
#user-list{
	float: left;
	overflow: auto;
	padding: 5px;
	margin:0 0 0 .8em;
	font-size: 120%;
	width: 200px;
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
var gc_roll_once = false;
String.prototype.trim = function() { return this.replace(/^\s+|\s+$/, ''); };
function ajxmod(a,b,c){
	return(xx({div:a,url:'/components/'+a+'/',pars:b,callback:c}));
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
	//ajxmod('users');
	ajxmod('roll',{ronce:gc_roll_once},scroll2end);
	gc_roll_once = true;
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
		<input id="joinbutton" type="submit" value="Join">

	
	</div>
	</form>
</div>	

<?php endif; ?>

<div class="legal">&copy;2008 Kleus</div>

</body>
<html>