/* ==========================================
   Script: 4.scripts_triggers.sql

   R.N.01. No emitir resultados de pruebas anteriores a su emmisión.
    ========================================== */

    DELIMITER //
CREATE OR REPLACE TRIGGER tPruebaFechasInsert
BEFORE INSERT ON Pruebas FOR EACH ROW
BEGIN
    IF (NEW.fechaResolucion IS NOT NULL AND NEW.fechaResolucion < NEW.fechaEmision) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT =
        'RN-01: La fecha de resolución no puede ser anterior a la fecha de emisión';
    END IF;
END//
 
CREATE OR REPLACE TRIGGER tPruebaFechasUpdate
BEFORE UPDATE ON Pruebas FOR EACH ROW
BEGIN
    IF (NEW.fechaResolucion IS NOT NULL AND NEW.fechaResolucion < NEW.fechaEmision) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT =
        'RN-01: La fecha de resolución no puede ser anterior a la fecha de emisión';
    END IF;
END//
DELIMITER ;

-- PRUEBAS RN-01 (la 1ª debe fallar, la 2ª debe funcionar):
# INSERT INTO Pruebas (tipo, fechaEmision, fechaResolucion, veterinarioId, mascotaId)
#   VALUES ('Sangre', '2026-12-10', '2026-12-01', 1, 1);
# INSERT INTO Pruebas (tipo, fechaEmision, fechaResolucion, veterinarioId, mascotaId)
#   VALUES ('Sangre', '2026-12-01', '2026-12-10', 1, 1);


/* ==========================================
   R.N.02. No solapar citas de un mismo veterinario.
    ========================================== */

    DELIMITER //
CREATE OR REPLACE TRIGGER tcitasClinicaInsert
BEFORE INSERT ON citas FOR EACH ROW
BEGIN 
	DECLARE citasSolapadas INT;
	
	SET citasSolapadas = (SELECT COUNT(*) FROM citas WHERE 
		veterinarioId = NEW.veterinarioId 
		-- nueva cita empieza antes de que acabe una existente
		AND NEW.fechaCita < DATE_ADD(fechaCita, INTERVAL duracion MINUTE)
		-- además termina después de que empiece la existente
		AND DATE_ADD(NEW.fechaCita, INTERVAL NEW.duracion MINUTE) > fechaCita);
	
	IF citasSolapadas > 0 THEN
		SIGNAL SQLSTATE '45000'
		SET MESSAGE_TEXT = 'Error (R.N.02): El veterinario ya tiene una cita que se solapa con ese horario.';
	END IF;
	
	END//
	
    CREATE OR REPLACE TRIGGER tcitasClinicaUpdate
BEFORE UPDATE ON citas FOR EACH ROW
BEGIN 
	DECLARE citasSolapadas INT;
	
	SET citasSolapadas = (SELECT COUNT(*) FROM citas WHERE 
		veterinarioId = NEW.veterinarioId 
		-- nueva cita empieza antes de que acabe una existente
		AND NEW.fechaCita < DATE_ADD(fechaCita, INTERVAL duracion MINUTE)
		-- además termina después de que empiece la existente
		AND DATE_ADD(NEW.fechaCita, INTERVAL NEW.duracion MINUTE) > fechaCita);
	
	IF citasSolapadas > 0 THEN
		SIGNAL SQLSTATE '45000'
		SET MESSAGE_TEXT = 'Error (R.N.02): El veterinario ya tiene una cita que se solapa con ese horario.';
	END IF;
	
	END//

	DELIMITER ;

    /* ==========================================
    R.N.03. No debe haber dos mascotas con el mismo chip.
    Esta restricción se implementa mediante la restricción UNIQUE en la tabla Mascotas.
    ========================================== */

    /* ==========================================
    R.N.04. Asignación correcta de clínica. Una cita solo debe registrarse en una clínica si al veterinario que la atenderá le corresponde esa clínica.
    ========================================== */

    DELIMITER //
CREATE OR REPLACE TRIGGER tCitaClinicaVeterinarioInsert
BEFORE INSERT ON Citas FOR EACH ROW
BEGIN
    DECLARE veterinarioEnClinica INT;
    SET veterinarioEnClinica = (SELECT COUNT(*) FROM VeterinariosClinicas
    WHERE veterinarioId = NEW.veterinarioId
      AND clinicaId = NEW.clinicaId);

    IF (veterinarioEnClinica = 0) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Error (R.N.04): El veterinario no trabaja ni realiza visitas en esa clínica.';
    END IF;
END//

CREATE OR REPLACE TRIGGER tCitaClinicaVeterinarioUpdate
BEFORE UPDATE ON Citas FOR EACH ROW
BEGIN
    DECLARE veterinarioEnClinica INT;
    SET veterinarioEnClinica = (SELECT COUNT(*) FROM VeterinariosClinicas
    WHERE veterinarioId = NEW.veterinarioId
      AND clinicaId = NEW.clinicaId);

    IF (veterinarioEnClinica = 0) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Error (R.N.04): El veterinario no trabaja ni realiza visitas en esa clínica.';
    END IF;
END//

DELIMITER ;


/* ==========================================
   R.N.05. Dos muestras no pueden tener el mismo ID que las identifique. 
   Esta restricción se implementa mediante la restricción PRIMARY KEY en la tabla Muestras.
    ========================================== */

    DELIMITER //