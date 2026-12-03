DELIMITER //
CREATE OR REPLACE PROCEDURE
	pInsertCita (fecha DATE , d INT , estadoCita ENUM('Pendiente','Completado') ,idcliente INT,idveterinario INT, idmascota INT, idclinica INT)
	
	BEGIN
		INSERT INTO citas(fechaCita, duracion, estadoCita, clienteId, veterinarioId, mascotaId, clinicaId)
		VALUES (fecha,d,estadoCita,idcliente,idveterinario,idmascota,idclinica);
	END//
	
	#CALL pInsertCita('2026-12-03', 30,'Pendiente', 5, 1, 2, 1)
