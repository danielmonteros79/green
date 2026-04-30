<?php
extract($_GET);
function miniature($pict, $res){
 	$tp = split("\.",$pict);
 	$tp = $tp[sizeof($tp)-1];

  switch($tp) {
  	case "gif": 			
  		$handle = imagecreatefromgif($pict);			
  		break;
  	case "jpg": 
  	case "jpeg":			
  		$handle = imagecreatefromjpeg($pict);			
  		break;
  	case "png":				
  		$handle = imagecreatefrompng($pict);			
  		break;
  	case "bmp":				
  		require "../libs/class.bmp.php";
  		$handle = imagecreatefrombmp($pict);			
  		break;  	
	}

	$x = imagesx($handle);
	$y = imagesy($handle);

  if($x > $y){                               
		$max = $x;                          
		$min = $y;                          
  }                                         
  if($x <=  $y){                               
		$max = $y;                          
		$min = $x;                          
  }

	$size_in_pixel = $res;
	$rate = $max/$size_in_pixel;
	$final_x = $x/$rate;
	$final_y = $y/$rate;

	if($final_x > $x) {
	      $final_x = $x;
	      $final_y = $y;
	}

	$final_x = ceil($final_x);
	$final_y = ceil($final_y);
	$black_picture = imageCreatetruecolor($final_x,$final_y);
	imagefill($black_picture,0,0,imagecolorallocate($black_picture, 255, 255, 255));
	imagecopyresampled($black_picture, $handle, 0, 0, 0, 0,$final_x, $final_y, $x, $y);
	imagejpeg($black_picture,'',100);
	imagedestroy($handle);
	imagedestroy($black_picture);
}

header("Content-type: image/jpeg"); 
miniature($u,$w);
?>