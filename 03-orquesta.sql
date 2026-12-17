CREATE TABLE orquesta (
    orqu_id INT IDENTITY(1,1) PRIMARY KEY NOT NULL,
    orqu_nombre VARCHAR(100) NOT NULL,
    orqu_clasificacion VARCHAR(50) NOT NULL,
    orqu_ciudad_origen VARCHAR(100),
    orqu_pais_origen VARCHAR(100),
    orqu_anio_fundacion INT,
	orqu_calificacion DECIMAL(3,1)
);
CREATE TABLE conciertos (
    conc_id INT IDENTITY(1,1) PRIMARY KEY NOT NULL,
    conc_ciudad VARCHAR(100) NOT NULL,
    conc_pais VARCHAR(100) NOT NULL,
    conc_anio INT NOT NULL,
    conc_clasificacion VARCHAR(50),
    conc_orquesta_id INT NOT NULL,    
    FOREIGN KEY (conc_orquesta_id)
    REFERENCES orquesta(orqu_id)
);

CREATE TABLE integrantes (
    inte_id INT IDENTITY(1,1) PRIMARY KEY NOT NULL,
    inte_nombres VARCHAR(100) NOT NULL,
    inte_posicion VARCHAR(100) NOT NULL,
    inte_sueldo DECIMAL(10,2),
    inte_experiencia INT,
    inte_orquesta_id INT NOT NULL,
    FOREIGN KEY (inte_orquesta_id)
    REFERENCES orquesta(orqu_id)
);

INSERT INTO orquesta
(orqu_nombre, orqu_clasificacion, orqu_ciudad_origen,
 orqu_pais_origen, orqu_anio_fundacion, orqu_calificacion)
VALUES
('Filarmónica de Buenos Aires', 'Orquesta Filarmónica', 'Buenos Aires', 'Argentina', 1946, 9.5),

('Sinfónica Nacional', 'Orquesta Sinfónica', 'Buenos Aires', 'Argentina', 1948, 8.9),

('Camerata Córdoba', 'Orquesta de Cámara', 'Córdoba', 'Argentina', 1985, 7.5),

('Orquesta de Cuerdas del Sur', 'Orquesta de Cuerdas', 'Bariloche', 'Argentina', 2005, 8.7),

('Filarmónica Juvenil', 'Orquesta Filarmónica', 'Rosario', 'Argentina', 2015, 9.1);

INSERT INTO conciertos
(conc_ciudad, conc_pais, conc_anio,
 conc_clasificacion, conc_orquesta_id)
VALUES
('Buenos Aires', 'Argentina', 2018, 'Gala', 1),
('Buenos Aires', 'Argentina', 2019, 'Festival', 2),
('Córdoba', 'Argentina', 2018, 'Cámara', 3),
('Bariloche', 'Argentina', 2020, 'Especial', 4),
('Rosario', 'Argentina', 2018, 'Juventud', 5);

INSERT INTO integrantes
(inte_nombres, inte_posicion, inte_sueldo,
 inte_experiencia, inte_orquesta_id)
VALUES

('Juan Perez', 'Violinista', 1200, 10, 1),
('Ana Lopez', 'Violinista', 1300, 8, 1),
('Carlos Ruiz', 'Director', 3000, 20, 1),
('Maria Gomez', 'Pianista', 2000, 12, 1),
('Lucas Diaz', 'Cellista', 1800, 7, 1),
('Pedro Silva', 'Trompetista', 1600, 9, 1),

('Laura Torres', 'Violinista', 1250, 6, 2),
('Miguel Castro', 'Director', 2800, 18, 2),
('Sofia Medina', 'Flautista', 1700, 5, 2),
('Diego Ramos', 'Cellista', 1750, 7, 2),
('Valentina Rios', 'Oboista', 1650, 4, 2),
('Javier Acosta', 'Percusionista', 1550, 5, 2),

('Camila Fernandez', 'Violinista', 1100, 3, 3),
('Nicolas Herrera', 'Pianista', 1500, 4, 3),
('Agustina Vega', 'Cellista', 1450, 5, 3),

('Bruno Molina', 'Violinista', 1350, 7, 4),
('Julieta Ortiz', 'Director', 2900, 15, 4),
('Tomas Benitez', 'Contrabajista', 1700, 6, 4),

('Micaela Romero', 'Violinista', 1400, 4, 5),
('Facundo Alvarez', 'Director', 3200, 14, 5),
('Emilia Sosa', 'Flautista', 1900, 6, 5),
('Martin Ferreyra', 'Percusionista', 1750, 5, 5),
('Paula Navarro', 'Cellista', 1850, 8, 5),
('Ignacio Suarez', 'Trompetista', 1700, 4, 5);

SELECT DISTINCT orqu_nombre,orqu_ciudad_origen FROM orquesta
JOIN conciertos ON orqu_id = conc_orquesta_id
WHERE conc_anio = 2018 AND orqu_ciudad_origen = conc_ciudad;

SELECT inte_nombres,inte_posicion,orqu_nombre FROM integrantes
JOIN orquesta ON inte_orquesta_id = orqu_id
WHERE orqu_calificacion > 8;

SELECT inte_nombres,inte_posicion,inte_sueldo FROM integrantes
WHERE inte_sueldo > (SELECT AVG(inte_sueldo) FROM integrantes WHERE inte_posicion = 'Violinista');

SELECT * FROM orquesta 
WHERE orqu_calificacion > 8 AND orqu_anio_fundacion > (SELECT MIN(orqu_anio_fundacion)FROM orquesta WHERE orqu_clasificacion = 'Orquesta de Cámara');

SELECT inte_nombres,inte_posicion,orqu_nombre FROM integrantes
JOIN orquesta ON inte_orquesta_id = orqu_id
WHERE inte_orquesta_id IN (SELECT inte_orquesta_id FROM integrantes
GROUP BY inte_orquesta_id
HAVING COUNT(*) > 5 -- Gran Orquesta +5
);