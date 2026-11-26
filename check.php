<?php
//*
if (isset($_GET['email']) ) $email=$_GET['email'];
//*/
if (isset($_POST['email']) ) $email=$_POST['email'];

$id=-1;
$permitir=1; // SI
if (isset($email)) {
	include 'connect.php';
	$result=mysqli_query($con,"SELECT id, nombre, apellidos, tiempo FROM usuarios WHERE email='$email'");
	if (mysqli_num_rows($result)==1) {
		$result=mysqli_fetch_array($result);
		$id=$result[0];
		$nombre=$result[1]." ".$result[2];
		if ($result[3]>0) $permitir=0; // NO -- si tiene tiempo, es que ya ha jugado
	}
	$filename = "http://".$_SERVER["HTTP_HOST"].dirname($_SERVER["PHP_SELF"])."/fotos/".$id.".jpg";
}
print("id=".$id);
print("&permitir=".$permitir);
if (isset($filename)) print("&foto=".$filename);
if (isset($nombre)) print("&nombre=".$nombre);
?>