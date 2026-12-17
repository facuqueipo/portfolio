CREATE TABLE empresa (
	empr_id INT IDENTITY(1,1) PRIMARY KEY NOT NULL,
	empr_nombre VARCHAR(255) NOT NULL,
	empr_ciudad VARCHAR(255),
	empr_telefono VARCHAR(255)
);

CREATE TABLE colectivo (
	cole_id INT IDENTITY(1,1) PRIMARY KEY NOT NULL,
	cole_patente VARCHAR(255) NOT NULL,
	cole_modelo VARCHAR(255),
	cole_capacidad INT NOT NULL,
	cole_empr_id INT NOT NULL,
	FOREIGN KEY (cole_empr_id)
	REFERENCES empresa(empr_id)
);

CREATE TABLE plataforma (
	plat_id INT IDENTITY(1,1) PRIMARY KEY NOT NULL,
	plat_numero INT NOT NULL,
	plat_estado VARCHAR(255)
	CHECK(plat_estado IN ('Disponible','Ocupada','Mantenimiento'))
);

CREATE TABLE viajes (
	viaj_id INT IDENTITY(1,1) PRIMARY KEY NOT NULL,
	viaj_destino VARCHAR(255) NOT NULL,
	viaj_salida DATETIME NOT NULL,
	viaj_estado VARCHAR(255)
	CHECK(viaj_estado IN ('Programado','En Curso','Finalizado','Cancelado')),
	viaj_cole_id INT NOT NULL,
	viaj_plat_id INT NOT NULL,
	FOREIGN KEY (viaj_cole_id)
	REFERENCES colectivo(cole_id),
	FOREIGN KEY (viaj_plat_id)
	REFERENCES plataforma(plat_id)
);

CREATE TABLE pasajeros (
	pasa_id INT IDENTITY(1,1) PRIMARY KEY NOT NULL,
	pasa_pasajero VARCHAR(255) NOT NULL,
	pasa_asiento INT NOT NULL,
	pasa_precio DECIMAL(10,2) NOT NULL,
	pasa_viaj_id INT NOT NULL,
	FOREIGN KEY (pasa_viaj_id)
	REFERENCES viajes(viaj_id)
);

INSERT INTO empresa
VALUES
('Flecha Bus','Buenos Aires','111111'),
('Via Bariloche','Bariloche','222222'),
('Crucero del Norte','Posadas','333333');

INSERT INTO colectivo
VALUES
('AA111AA','Mercedes',50,1),
('BB222BB','Scania',40,1),
('CC333CC','Volvo',60,2),
('DD444DD','Mercedes',45,3);

INSERT INTO plataforma
VALUES
(1,'Disponible'),
(2,'Ocupada'),
(3,'Mantenimiento'),
(4,'Disponible');

INSERT INTO viajes
VALUES
('Rosario','2026-06-10 08:00:00','Programado',1,1),
('Cordoba','2026-06-10 09:00:00','Programado',2,4),
('Mendoza','2026-06-10 10:00:00','En Curso',3,2),
('Posadas','2026-06-10 10:00:00','Programado',4,2),
('Mar del Plata','2026-06-10 15:00:00','En Curso',1,1);

INSERT INTO pasajeros
VALUES
('Juan Perez',1,15000,1),
('Ana Lopez',2,15000,1),
('Pedro Gomez',3,15000,1),
('Maria Ruiz',1,18000,2),
('Carlos Diaz',2,18000,2),
('Lucas Silva',1,25000,3),
('Sofia Torres',2,25000,3),
('Martin Rios',3,25000,3),
('Laura Acosta',4,25000,3),
('Diego Benitez',1,22000,4),
('Valentina Sosa',1,17000,5),
('Julieta Medina',2,17000,5),
('Bruno Alvarez',3,17000,5),
('Tomas Herrera',4,17000,5);

SELECT * FROM viajes
WHERE viaj_estado='Programado'
ORDER BY viaj_salida;

SELECT plat_numero FROM plataforma
WHERE plat_estado<>'Disponible';

SELECT empr_nombre, SUM(pasa_precio) AS recaudacion FROM empresa
JOIN colectivo ON empr_id=cole_empr_id
JOIN viajes ON cole_id=viaj_cole_id
JOIN pasajeros ON viaj_id=pasa_viaj_id
GROUP BY empr_nombre;

SELECT viaj_id, COUNT(pasa_id) AS vendidos, cole_capacidad, COUNT(pasa_id)*100.0/cole_capacidad AS ocupacion FROM viajes
JOIN colectivo ON viaj_cole_id=cole_id
LEFT JOIN pasajeros ON viaj_id=pasa_viaj_id
GROUP BY viaj_id,cole_capacidad;

SELECT viaj_plat_id, viaj_salida, COUNT(*) AS cantidad FROM viajes
GROUP BY viaj_plat_id,viaj_salida
HAVING COUNT(*)>1;