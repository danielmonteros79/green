<script>
function set_ccode(a,b){
	qz(b,a.value);
}
</script>
<?php
$countries = $db->read("select * from countries",0);
$languages = $db->read("select * from languages",0);
?>	
<div id="top">
	<div class="left">
		<span class="home">Linco News Reader</span>
	</div>
	<div class="middle">
		<form name="q">
		<input type="text" name="q" maxlength=2048 size=55>
		<input type="submit" value="Buscar">
		</form>
	</div>
	<div class="right">
		<span class="info">
			<select name="feedID" onchange="set_ccode(this,'ccode');">
<?php
	foreach($countries as $row){
		$std = $row[ccode] == $ccode ? ' selected' : '';
		echo '<option value='.$row[ccode].$std.'>'.$row[country];
	}
?>			
			</select>
		</span>
		<span class="info">
			<select name="feedID" onchange="set_ccode(this,'lcode');">
<?php
	foreach($languages as $row){
		$std = $row[lang_code] == $lcode ? ' selected' : '';
		echo '<option value='.$row[lang_code].$std.'>'.$row[lang_name];
	}
?>			
			</select>
		</span>
	</div>
</div>

