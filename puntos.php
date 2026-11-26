<?php
/*
if (isset($_GET['id']) ) $id=$_GET['id'];
if (isset($_GET['puntos']) ) $puntos=$_GET['puntos'];
//*/
if (isset($_POST['id'])) $id=$_POST['id'];
if (isset($_POST['puntos'])) $puntos=$_POST['puntos'];
if (isset($_POST['tiempo'])) $tiempo=$_POST['tiempo'];

$puesto=-1;
if (isset($id) && isset($puntos)) {
	include 'connect.php';
	// almacenar puntuacion
	$result=mysqli_query($con,"UPDATE usuarios SET puntos=$puntos, tiempo=$tiempo WHERE id=$id");
	// buscar posicion
	mysqli_query($con,"set @row_number:=0;");
	$result=mysqli_query($con,"select * from 
								(select id, (@row_number:=@row_number+1) as position from usuarios order by puntos desc, tiempo ASC) x
								where id='$id';");
	if (mysqli_num_rows($result)==1) {
		$result=mysqli_fetch_array($result);
		$id=$result[0];
		$puesto=$result[1];
	}
}
print("id=".$id);
print("&puesto=".$puesto);

?>