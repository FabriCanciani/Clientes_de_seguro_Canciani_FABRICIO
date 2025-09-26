
CREATE DATABASE IF NOT EXISTS ClientesSeguros;

USE ClientesSeguros;

CREATE TABLE Usuario (
    id_usuario INT AUTO_INCREMENT PRIMARY KEY,
    dni INT UNIQUE NOT NULL UNIQUE,
    nombre VARCHAR(30) NOT NULL,
    apellido VARCHAR(30) NOT NULL,
   provincia VARCHAR(30) NOT NULL
);

INSERT INTO Usuario (dni, nombre, apellido, provincia) VALUES
('42168020', 'Fabricio', 'Canciani', 'Mendoza'),
('44273208', 'Victoria', 'Vered', 'Cordoba'),
('21373228', 'Monica', 'Negri', 'Mendoza');


-- Correccion de error del tutor para tabla usuario

ALTER TABLE Usuario
ADD COLUMN  email VARCHAR(50) DEFAULT NULL UNIQUE,
ADD COLUMN  telefono VARCHAR(50) DEFAULT NULL UNIQUE;

-- Agregamos más Usuarios:

INSERT INTO Usuario(dni, nombre, apellido, email, telefono, provincia) VALUES
('32456987', 'Luciano', 'Pereyra', 'luciano.p@gmail.com', '2614123456', 'San Juan'),
('37894521', 'Mariana', 'Lopez', 'mariana.lopez@hotmail.com', '3516789123', 'Cordoba'),
('40562314', 'Gustavo', 'Fernandez', 'g.fernandez@yahoo.com', '1134567890', 'Buenos Aires'),
('28956347', 'Paula', 'Gimenez', 'paula.gimenez@gmail.com', '3819876543', 'Tucuman'),
('35671289', 'Diego', 'Martinez', 'diego.martinez@outlook.com', '2994561234', 'Neuquen');

-- Realizamos la consulta:

SELECT * FROM Usuario;

-- Hacemos un subconsulta para buscar un usuario en especifico por su DNI:

SELECT nombre, apellido
	FROM Usuario
    WHERE dni = 42168020;

/* 
Creamos una tabla sobre los tipos de polizas que tiee cada cliente.
*/

USE ClientesSeguros;

CREATE TABLE Polizas (
    id_poliza INT AUTO_INCREMENT PRIMARY KEY,
    id_usuario INT NOT NULL,
    id_aseguradora INT NOT NULL,
    tipo_seguro VARCHAR(30) NOT NULL,
    numero_poliza VARCHAR(30) NOT NULL UNIQUE,
    fecha_inicio_vigencia DATE NOT NULL,
    fecha_fin_vigencia DATE NOT NULL,
    estado_poliza VARCHAR(15),
    FOREIGN KEY (id_usuario) REFERENCES Usuario(id_usuario),
    FOREIGN KEY (id_aseguradora) REFERENCES Aseguradora(id_aseguradora)
);


INSERT INTO Polizas (id_usuario, id_aseguradora, tipo_seguro, numero_poliza, fecha_inicio_vigencia, fecha_fin_vigencia, estado_poliza)
VALUES
(1, 1, 'Auto', 'AUTO-001', '2024-08-01', '2025-08-01', 'Vigente'),
(2, 2, 'Hogar', 'HOG-007', '2024-07-01', '2024-08-01', 'Vencida');

--
ALTER TABLE Polizas 
    ADD COLUMN id_tipo_seguro INT,
    ADD CONSTRAINT fk_tipo_seguro FOREIGN KEY (id_tipo_seguro) REFERENCES TipoSeguro(id_tipo_seguro);
    
    
-- En base a los nuevos clientes cargados en la base se le va asginar a que tipo de poliza y aseguradora pertenecen:

 INSERT INTO Polizas (id_usuario, id_aseguradora, tipo_seguro, numero_poliza, fecha_inicio_vigencia, fecha_fin_vigencia, estado_poliza)
VALUES
(3, 3, 'Vida', 'VID-003', '2025-09-01', '2025-10-01', 'VIGENTE'),
(4, 1, 'Auto', 'AUTO-004', '2025-06-01', '2025-07-01', 'VENCIDA'),
(5, 2, 'Hogar', 'HOG-005', '2025-09-05', '2025-10-05', 'VIGENTE'),
(6, 3, 'Accidentes Personales', 'ACC-006', '2025-05-10', '2025-06-10', 'VENCIDA'),
(7, 1, 'Vida', 'VID-007', '2025-09-01', '2025-10-01', 'VIGENTE'),
(8, 2, 'Auto', 'AUTO-008', '2025-07-01', '2025-08-01', 'VENCIDA');


SELECT * FROM Polizas;

/*
Cada usuario registrado con una poliza es asesorado por una compañia aseguradora en especial:
*/


USE ClientesSeguros;

CREATE TABLE IF NOT EXISTS Aseguradora (
id_aseguradora INT AUTO_INCREMENT PRIMARY KEY,
nombre_de_aseguradora VARCHAR(50) NOT NULL
);
INSERT INTO Aseguradora (nombre_de_aseguradora) VALUES
('Mercantil'),
('San Cristobal'),
('Seguros Rivadavia');

-- Agrego una compañia mas de seguros para agregar mas contenido a mi base de datos:

INSERT INTO Aseguradora (nombre_de_aseguradora) VALUES
('Experta');

/*
Cada cliente al elegir una compañia se le asigna una poliza de acuerdo al tipo de seguro que requiere el mismo.
Para esto se realiza la siguiente tabla para seleccionar el tipo de seguro que necesite.
Esto me permititra tener toda la informacion mas ordenada:
*/

USE CLientesSeguros;

CREATE TABLE TipoSeguro(
  id_tipo_seguro INT AUTO_INCREMENT PRIMARY KEY,
    nombre_tipo VARCHAR(50) NOT NULL UNIQUE
);

INSERT INTO TipoSeguro(nombre_tipo) VALUES
('Automotor'),
('Hogar'),
('Vida'),
('Salud'),
('ArticulosPersonales');

/*
Cada usuario registrado, trenda una seccion de siniestros.
Ahi cargaran la fecha del accidente y una descripcion del hecho ocurrido:
*/

USE ClientesSeguros;

CREATE TABLE Siniestros(
    id_siniestro INT AUTO_INCREMENT PRIMARY KEY,
    id_poliza INT NOT NULL,
    fecha_siniestro DATE NOT NULL,
    descripcion TEXT NOT NULL,
    FOREIGN KEY (id_poliza) REFERENCES Polizas (id_poliza)
    
    );

-- Realizamos una inserccion:

/*
Cliente N°1: tvo un accidente automovilistico con su poliza AUTO-0001
*/

INSERT INTO Siniestros(id_poliza, fecha_siniestro, descripcion) VALUES
(1, "2025-08-21", "Accidente en Avenida Mitre en Junin, Mendoza. El otro vehiculo paso un semaforo en rojo");

-- Realizamos unas consulta:

SELECT u.nombre, u.apellido,u.dni, p.numero_poliza, s.fecha_siniestro, s.descripcion
FROM Usuario u
LEFT JOIN Polizas p ON u.id_usuario = p.id_usuario
LEFT JOIN Siniestros s ON p.id_poliza = s.id_poliza
WHERE u.id_usuario = 1;

/*
A cada encargado de la aseguradora tendra una tala de observaciones donde podra subir datos del cliente.
Pudiendo cargar la poliza, la observacion y la fecha de la misma:
*/

USE ClientesSeguros;

CREATE TABLE Observaciones (
    id_observacion INT AUTO_INCREMENT PRIMARY KEY,
    id_usuario INT NOT NULL,
    id_poliza INT NULL,
    comentario TEXT NOT NULL,
    usuario_responsable VARCHAR(100), 
    fecha_observacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (id_usuario) REFERENCES Usuario(id_usuario),
    FOREIGN KEY (id_poliza) REFERENCES polizas(id_poliza)
    );
    
/*
Guarda todos los archivos/documentos que el cliente presentó (DNI, recibo de sueldo, comprobantes, etc.).
*/

USE ClientesSeguros;

CREATE TABLE documentacion_usuario (
    id_documento INT AUTO_INCREMENT PRIMARY KEY,
    id_usuario INT NOT NULL,
    tipo_documento VARCHAR(100) NOT NULL, -- Ej: DNI, Recibo de sueldo
    nombre_archivo VARCHAR(255),
    url_archivo VARCHAR(500),             -- Si se guarda en servidor
    fecha_carga TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    estado ENUM('Pendiente','Aprobado','Rechazado') DEFAULT 'Pendiente',
    FOREIGN KEY (id_usuario) REFERENCES Usuario(id_usuario)
);