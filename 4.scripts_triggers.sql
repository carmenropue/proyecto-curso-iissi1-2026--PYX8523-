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
#   VALUES ('Sangre', '2026-12-10', '2026-12-01', 1, 1); -- ERROR
# INSERT INTO Pruebas (tipo, fechaEmision, fechaResolucion, veterinarioId, mascotaId)
#   VALUES ('Sangre', '2026-12-01', '2026-12-10', 1, 1); -- OK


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
        AND citaId != OLD.citaId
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

    -- PRUEBAS RN-02 (veterinario 1, clínica 1, cliente 5):
# INSERT INTO Citas (fechaCita, duracion, clienteId, veterinarioId, mascotaId, clinicaId)
#   VALUES ('2026-12-20 10:00:00', 30, 5, 1, 1, 1);   -- OK
# INSERT INTO Citas (fechaCita, duracion, clienteId, veterinarioId, mascotaId, clinicaId)
#   VALUES ('2026-12-20 10:15:00', 30, 5, 1, 2, 1);   -- ERROR (se solapa)
# INSERT INTO Citas (fechaCita, duracion, clienteId, veterinarioId, mascotaId, clinicaId)
#   VALUES ('2026-12-20 10:30:00', 30, 5, 1, 2, 1);   -- OK (empieza justo al acabar la otra)

    /* ==========================================
    R.N.03. No debe haber dos mascotas con el mismo chip.
    Esta restricción se implementa mediante la restricción UNIQUE en la tabla Mascotas.
    ========================================== */

    /* ==========================================
    R.N.04. Asignación correcta de clínica. Una cita solo debe registrarse en una clínica si al veterinario que la atenderá le corresponde esa clínica.
    ========================================== */

    DELIMITER //
CREATE OR REPLACE TRIGGER tClinicaVeterinarioInsert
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

CREATE OR REPLACE TRIGGER tClinicaVeterinarioUpdate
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

-- PRUEBAS RN-04 (el veterinario 1 está en las clínicas 1 y 2, no en la 3):
# INSERT INTO Citas (fechaCita, duracion, clienteId, veterinarioId, mascotaId, clinicaId)
#   VALUES ('2026-12-21 09:00:00', 30, 5, 1, 1, 3);   -- ERROR
# INSERT INTO Citas (fechaCita, duracion, clienteId, veterinarioId, mascotaId, clinicaId)
#   VALUES ('2026-12-21 09:00:00', 30, 5, 1, 1, 2);   -- OK

/* ==========================================
   R.N.05. Dos muestras no pueden tener el mismo ID que las identifique. 
   Esta restricción se implementa mediante la restricción PRIMARY KEY en la tabla Muestras.
    ========================================== */

/* ==========================================
   R.N.06. Un veterinario no puede tener más de 8 citas en un día.
    ========================================== */

    DELIMITER //
    CREATE OR REPLACE TRIGGER tCitasVeterinarioInsert
    BEFORE INSERT ON Citas FOR EACH ROW
    BEGIN
        DECLARE numCitas INT;
        SET numCitas = (SELECT COUNT(*) FROM Citas 
        WHERE veterinarioId = NEW.veterinarioId 
        AND DATE(fechaCita) = DATE(NEW.fechaCita));

        IF (numCitas >= 8) THEN -- No cuenta la nueva cita, entonces si es > 8, podría llegar a tener 9.
            SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Error (R.N.06): El veterinario ya tiene 8 citas en ese día.';
        END IF;
    END//

    CREATE OR REPLACE TRIGGER tCitasVeterinarioUpdate
    BEFORE UPDATE ON Citas FOR EACH ROW
    BEGIN
        DECLARE numCitas INT;
        SET numCitas = (SELECT COUNT(*) FROM Citas 
        WHERE veterinarioId = NEW.veterinarioId 
        AND DATE(fechaCita) = DATE(NEW.fechaCita)
        AND citaId != OLD.citaId);

        IF (numCitas >= 8) THEN
            SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Error (R.N.06): El veterinario ya tiene 8 citas en ese día.';
        END IF;
    END//


    DELIMITER ;

    -- PRUEBA RN-06 (veterinario 11, clínica 2): 8 citas OK y la novena ERROR
# INSERT INTO Citas (fechaCita, duracion, clienteId, veterinarioId, mascotaId, clinicaId) VALUES
#   ('2026-12-23 09:00:00', 30, 5, 11, 1, 2), ('2026-12-23 09:30:00', 30, 5, 11, 1, 2),
#   ('2026-12-23 10:00:00', 30, 5, 11, 1, 2), ('2026-12-23 10:30:00', 30, 5, 11, 1, 2),
#   ('2026-12-23 11:00:00', 30, 5, 11, 1, 2), ('2026-12-23 11:30:00', 30, 5, 11, 1, 2),
#   ('2026-12-23 12:00:00', 30, 5, 11, 1, 2), ('2026-12-23 12:30:00', 30, 5, 11, 1, 2);
# INSERT INTO Citas (fechaCita, duracion, clienteId, veterinarioId, mascotaId, clinicaId)
#   VALUES ('2026-12-23 13:00:00', 30, 5, 11, 1, 2);   -- ERROR
# DELETE FROM Citas WHERE veterinarioId = 11 AND DATE(fechaCita) = '2026-12-23';  -- limpiar

    /* ==========================================
    R.N.07. Un veterinario solo puede atender en una clínica por día.
    ========================================== */

    DELIMITER //
    CREATE OR REPLACE TRIGGER tVeterinarioClinicaInsert
    BEFORE INSERT ON Citas FOR EACH ROW
    BEGIN
        DECLARE numClinicas INT;
        SET numClinicas = (SELECT COUNT(*) FROM Citas 
        WHERE veterinarioId = NEW.veterinarioId 
        AND DATE(fechaCita) = DATE(NEW.fechaCita)
        AND clinicaId != NEW.clinicaId);

        IF (numClinicas >= 1) THEN
            SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Error (R.N.07): El veterinario ya tiene una cita en otra clínica ese día.';
        END IF;
    END//
    
CREATE OR REPLACE TRIGGER tVeterinarioClinicaUpdate
BEFORE UPDATE ON Citas FOR EACH ROW
BEGIN
    DECLARE numClinicas INT;
 
    SET numClinicas = (SELECT COUNT(*) FROM Citas
        WHERE veterinarioId = NEW.veterinarioId
        AND DATE(fechaCita) = DATE(NEW.fechaCita)
        AND clinicaId != NEW.clinicaId
        AND citaId != OLD.citaId);
 
    IF (numClinicas >= 1) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Error (R.N.07): El veterinario ya tiene una cita en otra clínica ese día.';
    END IF;
END//

DELIMITER ;

-- PRUEBAS RN-07 (el veterinario 1 está en las clínicas 1 y 2):
# INSERT INTO Citas (fechaCita, duracion, clienteId, veterinarioId, mascotaId, clinicaId)
#   VALUES ('2026-12-24 09:00:00', 30, 5, 1, 1, 1);   -- OK
# INSERT INTO Citas (fechaCita, duracion, clienteId, veterinarioId, mascotaId, clinicaId)
#   VALUES ('2026-12-24 11:00:00', 30, 5, 1, 2, 2);   -- ERROR (mismo día, otra clínica)
# INSERT INTO Citas (fechaCita, duracion, clienteId, veterinarioId, mascotaId, clinicaId)
#   VALUES ('2026-12-25 11:00:00', 30, 5, 1, 2, 2);   -- OK (otro día)