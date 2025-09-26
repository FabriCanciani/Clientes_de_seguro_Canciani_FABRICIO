
USE ClientesSeguros;


-- Se utilizara un TRIGGER para actualizar el estado de una poliza, es decir, se calcularia automaticamente el estado inicial segun la fecha:

DELIMITER //
CREATE TRIGGER t_estado_poliza
BEFORE INSERT ON Polizas
FOR EACH ROW
BEGIN
    IF NEW.fecha_fin_vigencia < CURDATE() THEN
        SET NEW.estado_poliza = 'VENCIDA';
    ELSE
        SET NEW.estado_poliza = 'VIGENTE';
    END IF;
END //
DELIMITER ;

-- El segundo TRIGGER consiste en mantener un contador de la cantidad de siniestros cargados.

DELIMITER //
CREATE TRIGGER t_contar_siniestros
AFTER INSERT ON Siniestros
FOR EACH ROW
BEGIN
    UPDATE Polizas
    SET cantidad_siniestros = cantidad_siniestros + 1
    WHERE id_poliza = NEW.id_poliza;
END //
DELIMITER ;