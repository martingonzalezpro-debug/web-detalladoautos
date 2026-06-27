<?php   
//configuracion de la conexion a la base de datos
    $host = "localhost";      
    $user = "MartinGlz";
    $password = "#1M#2Gonzalez";
    $database = "detallado_autos";

// crear conexion
$conn = new mysqli($host, $user, $password, $database);




// verificar la conexion

if ($conn->connect_error) {             
    die("Conexion fallida: " . $conn->connect_error);
}


// establecer conexion con la base de datos
$conn->set_charset("utf8mb4");

echo "Conexion exitosa a la base de datos: ";
?>