USE ClientesSeguros;

-- Para el primer Stored Procedures vamos a utilizarlo para registrar un nuevo siniestro, facilitandola carga del mismo en el cliente correspondiente:

DELIMITER //
CREATE PROCEDURE registrar_siniestro(
    IN p_id_poliza INT,
    IN p_fecha DATE,
    IN p_descripcion VARCHAR(255)
)
BEGIN
    INSERT INTO Siniestros (id_poliza, fecha_siniestro, descripcion)
    VALUES (p_id_poliza, p_fecha, p_descripcion);
END //
DELIMITER ;

-- Ejemplo

CALL registrar_siniestro(2, '2025-08-25', 'Choque leve en la Ruta 7');

-- Para la segunda consistira en actualizar estado de poliza sin tenerlo qeua actualizar manualmente:

DELIMITER //
CREATE PROCEDURE actualizar_estados_polizas()
BEGIN
    UPDATE Polizas
    SET estado_poliza = 'VENCIDA'
    WHERE fecha_fin_vigencia < CURDATE();
    
     UPDATE Polizas
    SET estado_poliza = 'VIGENTE'
    WHERE fecha_inicio_vigencia <= CURDATE()
      AND fecha_fin_vigencia >= CURDATE();
END //
DELIMITER ;

/*
Este procedimiento me da la información resumida de un cliente: sus pólizas, estado y cantidad de siniestros.
*/


DELIMITER //
CREATE PROCEDURE obtener_resumen_usuario(
    IN p_id_usuario INT
)
BEGIN
    SELECT 
        u.id_usuario,
        CONCAT(u.nombre, ' ', u.apellido) AS nombre_completo,
        p.id_poliza,
        p.estado_poliza,
        COUNT(s.id_siniestro) AS total_siniestros
    FROM Usuario u
    LEFT JOIN Polizas p ON u.id_usuario = p.id_usuario
    LEFT JOIN Siniestros s ON p.id_poliza = s.id_poliza
    WHERE u.id_usuario = p_id_usuario
    GROUP BY u.id_usuario, p.id_poliza;
END //
DELIMITER ;

-- Ejemplo:

CALL obtener_resumen_usuario(1);
