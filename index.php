<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>DETALLADOAUTOS</title>
</head>
<body>
    <h1>Bienvenido a Detallado Autos</h1>
    <h3>Lista de clientes registrados</h3>

    <?php
    include 'conn.php';

    // Consulta de clientes
    $sqlClientes = "SELECT * FROM clientes";
    $resultadoClientes = $conn->query($sqlClientes);

    if ($resultadoClientes === false) {
        die("Error en la consulta de clientes: " . $conn->error);
    }

    if ($resultadoClientes->num_rows > 0) {
        echo "<table border='1' cellpadding='5'>";
        echo "<tr><th>ID</th><th>Nombre</th><th>Teléfono</th><th>Correo</th><th>Domicilio</th><th>Modelo Auto</th><th>Año</th><th>Fecha Registro</th></tr>";
        while ($fila = $resultadoClientes->fetch_assoc()) {
            echo "<tr>";
            echo "<td>{$fila['id_cliente']}</td>";
            echo "<td>{$fila['nombre']}</td>";
            echo "<td>{$fila['telefono']}</td>";
            echo "<td>{$fila['correo']}</td>";
            echo "<td>{$fila['domicilio']}</td>";
            echo "<td>{$fila['modelo_auto']}</td>";
            echo "<td>{$fila['anio_auto']}</td>";
            echo "<td>{$fila['fecha_registro']}</td>";
            echo "</tr>";
        }
        echo "</table>";
    } else {
        echo "No hay clientes registrados.";
    }

    echo "<h3>Lista de citas registradas</h3>";

    // Consulta de citas
    $sqlCitas = "SELECT * FROM citas";
    $resultadoCitas = $conn->query($sqlCitas);

    if ($resultadoCitas === false) {
        die("Error en la consulta de citas: " . $conn->error);
    }

    if ($resultadoCitas->num_rows > 0) {
        echo "<table border='1' cellpadding='5'>";
        echo "<tr><th>ID Cita</th><th>ID Cliente</th><th>Tipo Servicio</th><th>Fecha</th><th>Hora</th><th>Estado</th><th>Costo</th><th>Observaciones</th><th>Fecha Creación</th></tr>";
        while ($fila = $resultadoCitas->fetch_assoc()) {
            echo "<tr>";
            echo "<td>{$fila['id_cita']}</td>";
            echo "<td>{$fila['id_cliente']}</td>";
            echo "<td>{$fila['tipo_servicio']}</td>";
            echo "<td>{$fila['fecha']}</td>";
            echo "<td>{$fila['hora']}</td>";
            echo "<td>{$fila['estado']}</td>";
            echo "<td>{$fila['costo']}</td>";
            echo "<td>{$fila['observaciones']}</td>";
            echo "<td>{$fila['fecha_creacion']}</td>";
            echo "</tr>";
        }
        echo "</table>";
    } else {
        echo "No hay citas registradas.";
    }

    $conn->close();
    ?>
</body>
</html>
