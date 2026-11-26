<?php
/*
if (isset($_GET['nombre']) ) $nombre=$_GET['nombre'];  
if (isset($_GET['apellidos']) ) $apellidos=$_GET['apellidos'];
if (isset($_GET['farmacia']) ) $farmacia=$_GET['farmacia'];
if (isset($_GET['direccion']) ) $direccion=$_GET['direccion'];
if (isset($_GET['ciudad']) ) $ciudad=$_GET['ciudad'];
if (isset($_GET['email']) ) $email=$_GET['email'];
if (isset($_GET['email']) ) $telefono=$_GET['telefono'];
//*/

if (isset($_POST['nombre']) ) $nombre=$_POST['nombre'];  
if (isset($_POST['apellidos']) ) $apellidos=$_POST['apellidos'];
if (isset($_POST['farmacia']) ) $farmacia=$_POST['farmacia'];
if (isset($_POST['direccion']) ) $direccion=$_POST['direccion'];
if (isset($_POST['ciudad']) ) $ciudad=$_POST['ciudad'];
if (isset($_POST['email']) ) $email=$_POST['email'];
if (isset($_POST['email']) ) $telefono=$_POST['telefono'];

$id=-1;
if (isset($nombre) && isset($apellidos) && isset($farmacia) && isset($direccion) && isset($ciudad) && isset($email) && isset($telefono) ) {
	include 'connect.php';
	// si primera vez que vota el usuario
	$existe=mysqli_query($con,"SELECT * FROM usuarios WHERE email='$email'");
	if (mysqli_num_rows($existe)==0) {
		// crear nuevo registro de usuario
		mysqli_query($con, "INSERT INTO usuarios (nombre, apellidos, farmacia, direccion, ciudad, email, telefono)
										  VALUES ('$nombre', '$apellidos', '$farmacia', '$direccion', '$ciudad', '$email', '$telefono')");
		$result=mysqli_query($con,"SELECT id FROM usuarios WHERE email='$email'");
		if (mysqli_num_rows($result)==1) {
			$result=mysqli_fetch_array($result);
			$id=$result[0];
		}
	}
}

print("id=".$id);

?>