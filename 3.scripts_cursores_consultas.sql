#RF 1 Consulta de las citas pendientes
SELECT 
    c.citaId,c.fechaCita,c.duracion,c.estadoCita,
	 u_cli.nombre AS nombreCliente,
    u_vet.nombre AS nombreVeterinario
FROM Citas c, Clientes cli, Usuarios u_cli, Veterinarios v, Usuarios u_vet
WHERE c.clienteId = cli.clienteId
  AND cli.clienteId = u_cli.usuarioId
  AND c.veterinarioId = v.veterinarioId
  AND v.veterinarioId = u_vet.usuarioId
  AND c.estadoCita = 'Pendiente'
ORDER BY c.fechaCita ASC;

#RF 2 Consulta de los trabajadores con mayor salario
	#VETERINARIOS
SELECT 
    u.nombre AS nombreVeterinario,
    v.salario
FROM Veterinarios v, Usuarios u
WHERE v.veterinarioId = u.usuarioId
ORDER BY v.salario DESC;
	
	#SALARIO MAXIMO Y MINIMO VETERINARIOS
SELECT 
    MAX(salario) AS salarioMaximoVet,
    MIN(salario) AS salarioMinimoVet
FROM Veterinarios;
	#RECEPCIONISTAS
SELECT 
    u.nombre AS nombreRecepcionista,
    r.salario
FROM Recepcionistas r, Usuarios u
WHERE r.recepcionistaId = u.usuarioId
ORDER BY r.salario DESC;

	#SALARIO MAXIMO Y MINIMO RECEPCIONISTAS
SELECT 
    MAX(salario) AS salarioMaximo,
    MIN(salario) AS salarioMinimo
FROM recepcionistas;

	#GESTOR DE PRUEBAS
SELECT 
    u.nombre AS nombreGestorPruebas,
    g.salario
FROM Gestores_Pruebas g, Usuarios u
WHERE g.gestorPruebasId = u.usuarioId
ORDER BY g.salario DESC;


	#SALARIO MACIMO Y MINIMO GESTORES DE PRUEBAS
SELECT 
    MAX(salario) AS salarioMaximo,
    MIN(salario) AS salarioMinimo
FROM gestores_pruebas;

#RF 3 Consulta de vacunas suministradas
SELECT 
    va.vacunaId,va.nombre AS nombreVacuna,va.fecha,va.estadoVacuna,
	 m.nombre AS nombreMascota,m.especie
FROM Vacunas va, Mascotas m
WHERE va.mascotaId = m.mascotaId
  AND va.estadoVacuna = 'Suministrada'
ORDER BY va.fecha DESC;

#RF 4 Consulta de gastos en recepcionistas y veterinarios
	#RECEPCIONISTAS (agrupado por clinicas)
SELECT 
    C.nombre AS nombreClinica,
    SUM(R.salario) AS gastoTotalRecepcionistas
FROM recepcionistas R, clinicas C
WHERE R.clinicaId = C.clinicaId
GROUP BY C.clinicaId, C.nombre;
	
	#VETERINARIOS
SELECT 
    SUM(V.salario) AS gastoTotalVeterinarios
FROM veterinarios V;

#RF 5 Consulta de pruebas en proceso
SELECT 
    p.pruebaId,
    p.tipo AS tipoPrueba,
    p.fechaEmision AS fechaPrueba,
    p.estadoPrueba,
    m.nombre AS nombreMascota,
    m.especie,
    u_cli.nombre AS nombreDueno,
    u_ges.nombre AS nombreGestor
FROM Pruebas p, Mascotas m, Clientes c, Usuarios u_cli, Gestores_Pruebas g, Usuarios u_ges
WHERE p.mascotaId = m.mascotaId
  AND m.clienteId = c.clienteId
  AND c.clienteId = u_cli.usuarioId
  AND p.gestorPruebasId = g.gestorPruebasId
  AND g.gestorPruebasId = u_ges.usuarioId
  AND p.estadoPrueba = 'Procesando'
ORDER BY p.fechaEmision DESC;
#RF 6 PRUEBAS PENDIENTES
SELECT P.pruebaId,
   	M.nombre AS nombreMascota,
   	UC.nombre AS nombreCliente,
  		UV.nombre AS nombreVeterinario
FROM Pruebas P
JOIN Mascotas M ON P.mascotaId = M.mascotaId
JOIN Clientes C ON M.clienteId = C.clienteId
JOIN Usuarios UC ON UC.usuarioId = C.clienteId
JOIN Veterinarios V ON P.veterinarioId = V.veterinarioId
JOIN Usuarios UV ON UV.usuarioId = V.veterinarioId
WHERE P.estadoPrueba = "Recibida";

#RF 7 Citas del día
SELECT UC.nombre AS nombreCliente,
   	M.nombre AS nombreMascota
   FROM Citas C
   JOIN Clientes CL ON C.clienteId = CL.clienteId
   JOIN Usuarios UC ON UC.usuarioId = CL.clienteId
   JOIN Mascotas M ON C.mascotaId = M.mascotaId
   WHERE C.fechaCita = CURDATE();

#RF 8 Numero de citas en los ultimos tres meses
SELECT COUNT(*)
	FROM usuarios U JOIN clientes C ON (U.usuarioId = C.clienteId) 
	JOIN citas ci ON (C.clienteId = ci.clienteId)
	WHERE ci.fechaCita >= DATE_SUB(CURDATE(), INTERVAL 3 MONTH);

#RF 9 Citas en el mes actual
SELECT 
    MONTH(ci.fechaCita) AS numeroMes,
    MONTHNAME(ci.fechaCita) AS nombreMes,
    COUNT(*) AS totalCitas
FROM Citas ci
WHERE YEAR(ci.fechaCita) = YEAR(CURDATE())
GROUP BY MONTH(ci.fechaCita)
ORDER BY numeroMes ASC;


#RF 10 Veterinario con más consultas en los ultimos 3 meses
SELECT 
        u.nombre AS nombreVeterinario,
        COUNT(c.citaId) AS totalConsultas
    FROM Veterinarios v
    NATURAL JOIN Citas c
    LEFT JOIN Usuarios u 
        ON v.veterinarioId = u.usuarioId
    WHERE c.fechaCita >= DATE_SUB(CURDATE(), INTERVAL 3 MONTH)
      AND c.estadoCita = 'Completado'
    GROUP BY v.veterinarioId, u.nombre
    ORDER BY totalConsultas DESC
    LIMIT 1;

#RF 11 Salario medio trabajadores
	#RECEPCIONISTAS
SELECT AVG(salario) AS salarioMedioVeterinarios
FROM recepcionistas;
	
	#VETERINARIOS
SELECT AVG(salario) AS salarioMedioVeterinarios
FROM veterinarios;

	#GESTORES DE PRUEBAS
SELECT AVG(salario) AS salarioMedioVeterinarios
FROM gestores_pruebas;

#RF 12 Todas las vacunas pendientes
SELECT v.vacunaId,	
	v.nombre AS nombreVacuna,
    v.fecha AS fechaProgramada,
    m.nombre AS nombreMascota,
    u.nombre AS nombreDueno
FROM Vacunas v NATURAL JOIN Mascotas m
LEFT JOIN Clientes c ON m.clienteId = c.clienteId
LEFT JOIN Usuarios u ON c.clienteId = u.usuarioId
WHERE v.estado = 'Pendiente'
ORDER BY v.fecha ASC;
