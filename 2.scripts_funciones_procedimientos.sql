#RF1
DELIMITER //
CREATE OR REPLACE PROCEDURE
	pInsertCita (fecha DATE , d INT , estadoCita ENUM('Pendiente','Completado') ,idcliente INT,idveterinario INT, idmascota INT, idclinica INT)
	
	BEGIN
		INSERT INTO citas(fechaCita, duracion, estadoCita, clienteId, veterinarioId, mascotaId, clinicaId)
		VALUES (fecha,d,estadoCita,idcliente,idveterinario,idmascota,idclinica);
	END//
	
	#CALL pInsertCita('2026-12-03', 30,'Pendiente', 5, 1, 2, 1)

		
#RF8
DELIMITER //
CREATE OR REPLACE FUNCTION
	visitasClientes3meses(nom VARCHAR(50)) RETURNS INT
BEGIN
	RETURN (
	SELECT COUNT(*)
	FROM usuarios U JOIN clientes C ON (U.usuarioId = C.clienteId) 
	JOIN citas ci ON (C.clienteId = ci.clienteId)
	WHERE U.nombre=nom AND ci.fechaCita >= DATE_SUB(CURDATE(), INTERVAL 3 MONTH)
	);
END//	
#SELECT visitasClientes3meses('Carlos');

#RF9
DELIMITER //
CREATE OR REPLACE FUNCTION mesConMasCitasAnio(p_anio INT)
RETURNS INT
READS SQL DATA
BEGIN
    DECLARE v_mes INT;
    SELECT MONTH(ci.fechaCita)
    INTO v_mes
    FROM citas ci
    WHERE YEAR(ci.fechaCita) = p_anio
    GROUP BY MONTH(ci.fechaCita)
    ORDER BY COUNT(*) DESC, v_mes ASC
    LIMIT 1;
    RETURN v_mes;
END//
#SELECT mesConMasCitasAnio(2025);
