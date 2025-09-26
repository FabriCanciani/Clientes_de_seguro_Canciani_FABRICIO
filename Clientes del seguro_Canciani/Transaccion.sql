USE ClientesSeguros;

/*
Se crea un STORED PROCEDURES junto con una TRANSACCION.
*/

DELIMITER //
CREATE PROCEDURE registrar_siniestro_con_observacion(
    IN p_id_poliza INT,
    IN p_fecha DATE,
    IN p_descripcion TEXT,
    IN p_usuario VARCHAR(100)
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
	
        ROLLBACK;
    END;

    START TRANSACTION;
    INSERT INTO Siniestros (id_poliza, fecha_siniestro, descripcion)
    VALUES (p_id_poliza, p_fecha, p_descripcion);

   
    INSERT INTO Observaciones (id_usuario, id_poliza, comentario, usuario_responsable)
    SELECT p.id_usuario, p.id_poliza, 
           CONCAT('Siniestro registrado: ', p_fecha, ' - ', p_descripcion),
           p_usuario
    FROM Polizas p
    WHERE p.id_poliza = p_id_poliza;

    COMMIT;
END //
DELIMITER ;


-- EJEMPLO DE USO:

CALL registrar_siniestro_con_observacion(
    1, 
    '2025-09-22', 
    'Colisión leve en intersección', 
    'Admin'
);