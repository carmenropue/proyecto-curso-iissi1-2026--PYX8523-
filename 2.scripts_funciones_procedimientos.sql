#RF1
DELIMITER //
CREATE OR REPLACE PROCEDURE
	pInsertCita (fecha DATETIME , d INT , estadoCita ENUM('Pendiente','Completado') ,idcliente INT,idveterinario INT, idmascota INT, idclinica INT)
	
	BEGIN
		INSERT INTO citas(fechaCita, duracion, estadoCita, clienteId, veterinarioId, mascotaId, clinicaId)
		VALUES (fecha,d,estadoCita,idcliente,idveterinario,idmascota,idclinica);
	END//
	
	#CALL pInsertCita('2026-12-03 10:30:00', 30,'Pendiente', 5, 1, 2, 1)

#RF2
DELIMITER //
CREATE OR REPLACE PROCEDURE pModificarTrabajador(
    idUsuario INT,
    nuevoSalario DECIMAL(10, 2),
    clinicaAntiguaId INT,
    nuevaClinicaId INT
)
BEGIN
    -- 1.Comprueba que el usuarioId coincide con el recepcionsita y actualiza sus datos
    IF EXISTS (SELECT * FROM Recepcionistas WHERE recepcionistaId = idUsuario) THEN
        IF (nuevoSalario IS NOT NULL) THEN
            UPDATE Recepcionistas SET salario = nuevoSalario WHERE recepcionistaId = idUsuario;
        END IF;
        IF (nuevaClinicaId IS NOT NULL) THEN
            UPDATE Recepcionistas SET clinicaId = nuevaClinicaId WHERE recepcionistaId = idUsuario;
        END IF;

    -- 2. Comprueba si es un gestor, en este caso no tiene clinica asociada
    ELSEIF EXISTS (SELECT * FROM Gestores_Pruebas WHERE gestorPruebasId = idUsuario) THEN
        IF (nuevoSalario IS NOT NULL) THEN
            UPDATE Gestores_Pruebas SET salario = nuevoSalario WHERE gestorPruebasId = idUsuario;
        END IF;

    -- 3. Comprueba si es veterinario, actualiza su salario, y los Ids de la tabla VeterinariosClinica
    ELSEIF EXISTS (SELECT * FROM Veterinarios WHERE veterinarioId = idUsuario) THEN
        IF (nuevoSalario IS NOT NULL) THEN
            UPDATE Veterinarios SET salario = nuevoSalario WHERE veterinarioId = idUsuario;
        END IF;
        IF (clinicaAntiguaId IS NOT NULL AND nuevaClinicaId IS NOT NULL) THEN
            UPDATE VeterinariosClinicas 
            SET clinicaId = nuevaClinicaId 
            WHERE veterinarioId = idUsuario AND clinicaId = clinicaAntiguaId;
        END IF;
    END IF;
END //
DELIMITER ;
-- call pModificarTrabajador(6,2200.0,1,2)

#RF3
DELIMITER //
CREATE OR REPLACE PROCEDURE pGestionarVacuna(
    idMascota INT,
    nombreVacuna VARCHAR(100),
    fechaVacuna DATE,
    idVacunaSuministrada INT
)
BEGIN
    -- 1. Añadir una vacuna pendiente a la mascota, comprobando siempre que los campos no sean nulos
    IF (nombreVacuna IS NOT NULL AND fechaVacuna IS NOT NULL) THEN
        INSERT INTO Vacunas (nombre, fecha, mascotaId)
        VALUES (nombreVacuna, fechaVacuna, idMascota);
    END IF;

    -- 2. Esta parte del codigo solo sirve para marcar suministrada la vacuna anteriormente insertada,
    IF (idVacunaSuministrada IS NOT NULL) THEN
        UPDATE Vacunas
        SET estadoVacuna = 'Suministrada'
        WHERE vacunaId = idVacunaSuministrada AND mascotaId = idMascota;
    END IF;
END //
DELIMITER ;

-- 1. Añadir una vacuna pendiente a la idMascota 1 (Tony)
	#CALL pGestionarVacuna(1, 'Vacuna Rabia', '2026-12-20', NULL);

-- 2. Marcar la vacuna de una mascota como suministrada, poniendo el idVacuna
	#CALL pGestionarVacuna(1, NULL, NULL, 3);

#RF4
DELIMITER //

CREATE OR REPLACE FUNCTION
	GastoSalariosClinica(n VARCHAR(50))
	RETURNS DECIMAL(10,2)
BEGIN
	DECLARE gastoRecepcionistas DECIMAL(10,2);
   DECLARE gastoVeterinarios DECIMAL(10,2);

   SET gastoRecepcionistas = (
   	SELECT SUM(R.salario)
      FROM Recepcionistas R JOIN Clinicas C
      ON R.clinicaId = C.clinicaId
      WHERE C.nombre = n
   );

   SET gastoVeterinarios = (
   	SELECT SUM(V.salario)
      FROM Veterinarios V JOIN VeterinariosClinicas VC
      ON V.veterinarioId = VC.veterinarioId
      JOIN Clinicas C
      ON VC.clinicaId = C.clinicaId
      WHERE C.nombre = n
   );
    
    RETURN IFNULL(gastoRecepcionistas, 0) + IFNULL(gastoVeterinarios, 0);
END //

DELIMITER ;

#SELECT GastoSalariosClinica("Clinica JJCC Madrid");

#RF5
DELIMITER //

CREATE OR REPLACE PROCEDURE
	ModificarPrueba(id INT,
   e ENUM("Recibida","Procesando","Enviada"),
   fr DATE,
   r varchar(100))
BEGIN
	UPDATE Pruebas P SET P.estadoPrueba = e,
                        P.fechaResolucion = fr,
                        P.resultado = r
   						WHERE P.pruebaId = id;
END //

DELIMITER ;

#CALL ModificarPrueba(1, "Enviada", "2026-09-28", "Fractura");

DELIMITER //

CREATE OR REPLACE PROCEDURE
	ConsultarPrueba(id INT)
BEGIN
	SELECT * FROM Pruebas WHERE pruebaId = id;
END //

DELIMITER ;

#CALL ConsultarPrueba(1);

#RF6
DELIMITER //

CREATE OR REPLACE PROCEDURE
	PruebasPendientes()
BEGIN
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
   
END //

DELIMITER ;

#CALL PruebasPendientes();

#RF7
DELIMITER //

CREATE OR REPLACE PROCEDURE
	CitasDelDia()
BEGIN
	SELECT UC.nombre AS nombreCliente,
   	M.nombre AS nombreMascota
   FROM Citas C
   JOIN Clientes CL ON C.clienteId = CL.clienteId
   JOIN Usuarios UC ON UC.usuarioId = CL.clienteId
   JOIN Mascotas M ON C.mascotaId = M.mascotaId
   WHERE DATE(C.fechaCita) = CURDATE();
   
END //

DELIMITER ;

#CALL CitasDelDia();
		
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

#RF10
DELIMITER //
CREATE PROCEDURE VeterinarioMasConsultas3Meses()
BEGIN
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
END//

DELIMITER ;


-- CALL VeterinarioMasConsultas3Meses();
#RF11
DELIMITER //
CREATE OR REPLACE FUNCTION salarioMedioRecepcionistas()
RETURNS DECIMAL(10,2)
BEGIN
	DECLARE salarioMedio DECIMAL(10,2) DEFAULT 0;
	SELECT AVG(r.salario) INTO salarioMedio FROM recepcionistas r;
	
	RETURN salarioMedio;
END //

DELIMITER ;

--SELECT salarioMedioRecepcionistas();

#RF12
DELIMITER //
CREATE OR REPLACE FUNCTION vacunasPendientes(n_mascotaId INT)
RETURNS INT
BEGIN
	DECLARE vacunasPendientesTotales INT DEFAULT 0;
	SELECT COUNT(*) INTO vacunasPendientesTotales FROM vacunas v
	WHERE v.estadoVacuna='Pendiente' AND v.mascotaId=n_mascotaId;
	
	RETURN vacunasPendientesTotales;
END //

DELIMITER ;

-- SELECT vacunasPendientes(1);	
