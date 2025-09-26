USE ClientesSeguros;

-- En esta Query vamos trabjar con las vistas

-- La primer Vista va a consistir en donde pueda ver a los clientes y las polizas con su respectiva aseguradora:

CREATE OR REPLACE VIEW vw_clientes_polizas AS
SELECT 
    u.id_usuario,
    u.nombre,
    u.apellido,
    u.provincia,
    a.nombre_de_aseguradora,
    ts.nombre_tipo AS tipo_seguro,
    p.numero_poliza,
    p.fecha_inicio_vigencia,
    p.fecha_fin_vigencia,
    p.estado_poliza
FROM Polizas p
JOIN Usuario u ON p.id_usuario = u.id_usuario
JOIN Aseguradora a ON p.id_aseguradora = a.id_aseguradora
JOIN TipoSeguro ts ON p.id_tipo_seguro = ts.id_tipo_seguro;

-- La segunda vista consiste en filtrar las polizas vigentes:

CREATE VIEW vw_polizas_vigentes AS
SELECT p.id_poliza, p.numero_poliza, u.nombre, u.apellido, a.nombre_de_aseguradora, ts.nombre_tipo
FROM Polizas p
JOIN Usuario u ON p.id_usuario = u.id_usuario
JOIN Aseguradora a ON p.id_aseguradora = a.id_aseguradora
JOIN TipoSeguro ts ON p.id_tipo_seguro = ts.id_tipo_seguro
WHERE p.estado_poliza = 'VIGENTE';

-- La tercer vista agregada para las segunda entrega me indica las polizas vencidas:

CREATE VIEW vw_polizas_vencidas AS
SELECT p.id_poliza, p.numero_poliza, u.nombre, u.apellido, a.nombre_de_aseguradora, ts.nombre_tipo
FROM Polizas p
JOIN Usuario u ON p.id_usuario = u.id_usuario
JOIN Aseguradora a ON p.id_aseguradora = a.id_aseguradora
JOIN TipoSeguro ts ON p.id_tipo_seguro = ts.id_tipo_seguro
WHERE p.estado_poliza = 'VENCIDA';

-- La cuarta Vista me va a filtrar todos los siniestros ocurridos:

CREATE VIEW vw_historial_siniestros AS
SELECT u.nombre, u.apellido, p.numero_poliza, s.fecha_siniestro, s.descripcion
FROM Siniestros s
JOIN Polizas p ON s.id_poliza = p.id_poliza
JOIN Usuario u ON p.id_usuario = u.id_usuario;






