USE ClientesSeguros;

-- Coloco una funcion en la que me calcule los dias restantes de la póliza:
-- Va a ser utilizada para saber cuanto dura una poliza.

DELIMITER //
CREATE FUNCTION dias_restantes_poliza(id_poliza INT)
RETURNS INT
DETERMINISTIC
BEGIN
    DECLARE dias_restantes INT;
    SELECT DATEDIFF(fecha_fin_vigencia, CURDATE())
    INTO dias_restantes
    FROM Polizas
    WHERE id_poliza = id_Poliza;
    RETURN dias_restantes;
END //
DELIMITER ;
/*
Caso de prueba
*/

INSERT INTO Polizas (id_usuario, id_aseguradora, tipo_seguro, numero_poliza, fecha_inicio_vigencia, fecha_fin_vigencia)
VALUES (4, 1, 'Automotor', 'AUTO-005', '2025-01-01', '2025-12-31');


SELECT numero_poliza FROM Polizas;

-- La segunda poliza me permite calcular la cantidad de siniestros de un cliente

DELIMITER //
CREATE FUNCTION cantidad_siniestros_cliente(id_usuario INT)
RETURNS INT
DETERMINISTIC
BEGIN
    DECLARE total_siniestros INT;

    SELECT COUNT(*)
    INTO total_siniestros
    FROM Siniestros s
    JOIN Polizas p ON s.id_poliza = p.id_poliza
    WHERE p.id_usuario = id_usuario;

    RETURN total_siniestros;
END //
DELIMITER ;

/*
Caso de prueba
*/

INSERT INTO Siniestros (id_poliza, fecha_siniestro, descripcion)
VALUES 
(5, '2025-05-10', 'Choque leve'),
(6, '2025-06-15', 'Rotura de parabrisas');

SELECT cantidad_siniestros_cliente(2) AS total_siniestros;

SELECT s.id_siniestro,
       s.fecha_siniestro,
       s.descripcion,
       p.numero_poliza
FROM Siniestros s
JOIN Polizas p ON s.id_poliza = p.id_poliza
WHERE p.id_usuario = 2;
