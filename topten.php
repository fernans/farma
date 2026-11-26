<?php

include 'connect.php';

// buscar posicion
mysqli_query($con,"set @row_number:=0;");
$result=mysqli_query($con,"select *, (@row_number:=@row_number+1) as position from usuarios order by puntos desc, tiempo ASC limit 10");
// salida as JSON
//print("{scores:["); // inicio lista
print("["); // inicio lista
while ($row=mysqli_fetch_array($result)) {
	if (isset($nonFirst)) print(",");
	print("{");
		print('"position":'.$row['position']);
		print(', "id":'.$row['id']);
		print(', "puntos":'.$row['puntos']);
		print(', "tiempo":'.$row['tiempo']);
		print(', "nombre":'.'"'.$row['nombre']." ".$row['apellidos'].'"');
		$filename = "http://".$_SERVER["HTTP_HOST"].dirname($_SERVER["PHP_SELF"])."/fotos/".$row['id'].".jpg";
		print(', "foto":'.'"'.$filename.'"');
	print("}");
	$nonFirst=true;
}
print("]"); // fin lista
//print("]}"); // fin lista

?>