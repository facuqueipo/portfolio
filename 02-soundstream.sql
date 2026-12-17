CREATE TABLE Artistas (
ArtistaID INT PRIMARY KEY IDENTITY(1,1),
Nombre VARCHAR(100) NOT NULL, 
Pais VARCHAR(50) ); 
CREATE TABLE Albumes ( 
AlbumID INT PRIMARY KEY IDENTITY(1,1), 
Titulo VARCHAR(150) NOT NULL, 
AnioLanzamiento INT, 
ArtistaID INT FOREIGN KEY REFERENCES Artistas(ArtistaID) );
CREATE TABLE Canciones (
CancionID INT PRIMARY KEY IDENTITY(1,1), 
Titulo VARCHAR(150) NOT NULL,
DuracionSegundos INT, 
AlbumID INT FOREIGN KEY REFERENCES Albumes(AlbumID) );
CREATE TABLE Usuarios ( UsuarioID INT PRIMARY KEY IDENTITY(1,1),
Nombre VARCHAR(100),
TipoSuscripcion VARCHAR(20) CHECK (TipoSuscripcion IN ('Gratis', 'Premium')) ); 
CREATE TABLE HistorialReproducciones ( ReproduccionID INT PRIMARY KEY IDENTITY(1,1), 
UsuarioID INT FOREIGN KEY REFERENCES Usuarios(UsuarioID),
CancionID INT FOREIGN KEY REFERENCES Canciones(CancionID), 
FechaReproduccion DATETIME DEFAULT GETDATE() );
-- Insertar Datos de Prueba 
INSERT INTO Artistas
VALUES ('Soda Stereo', 'Argentina'),
('Shakira', 'Colombia'), 
('Daft Punk', 'Francia');
INSERT INTO Albumes
VALUES ('Signos', 1986, 1), 
('Pies Descalzos', 1995, 2), 
('Discovery', 2001, 3);
INSERT INTO Canciones 
VALUES ('Persiana Americana', 290, 1),
('Signos', 316, 1),
('Estoy Aquí', 232, 2), 
('Antología', 254, 2), 
('One More Time', 320, 3), 
('Harder, Better, Faster, Stronger', 224, 3);
INSERT INTO Usuarios 
VALUES ('Carlos G.', 'Premium'),
('Ana M.', 'Gratis'), 
('Luis P.', 'Premium'); 
INSERT INTO HistorialReproducciones (UsuarioID, CancionID, FechaReproduccion) 
VALUES (1, 1, '2026-06-01'), 
(1, 2, '2026-06-02'),
(2, 1, '2026-06-02'),
(3, 5, '2026-06-03'),
(1, 5, '2026-06-04'),
(2, 3, '2026-06-05'),
(3, 6, '2026-06-06'),
(1, 1, '2026-06-07'),
(2, 6, '2026-06-07');  

-- Punto 1

select Nombre, count(Albumes.AlbumID) as Total_Albumes, count(Canciones.CancionID) as Total_Canciones from Artistas
join Albumes on Albumes.ArtistaID = Artistas.ArtistaID 
join Canciones on Canciones.AlbumID = Albumes.AlbumID
GROUP BY Artistas.Nombre
ORDER BY Total_Canciones DESC;

-- Punto 2 

WITH Reproducciones AS (
    SELECT Canciones.CancionID,Canciones.Titulo AS Cancion,Artistas.Nombre AS Artista,COUNT(HistorialReproducciones.ReproduccionID) AS TotalReproducciones FROM Canciones
    join Albumes ON Canciones.AlbumID = Albumes.AlbumID
    join Artistas ON Albumes.ArtistaID = Artistas.ArtistaID
    join HistorialReproducciones ON Canciones.CancionID = HistorialReproducciones.CancionID
    GROUP BY Canciones.CancionID, Canciones.Titulo, Artistas.Nombre
),
Ranking AS
(
    SELECT *,
        DENSE_RANK() OVER
        (ORDER BY TotalReproducciones DESC) AS Posicion
    FROM Reproducciones
)
SELECT
    Cancion,
    Artista,
    TotalReproducciones,
    Posicion
FROM Ranking
WHERE Posicion <= 3
ORDER BY Posicion, TotalReproducciones desc;

-- Punto 3

WITH UsuariosActivos AS
(
    SELECT Usuarios.UsuarioID, Usuarios.Nombre, Usuarios.TipoSuscripcion, COUNT(DISTINCT HistorialReproducciones.CancionID) AS CancionesDistintas, AVG(Canciones.DuracionSegundos / 60.0) AS PromedioMinutos FROM Usuarios
	JOIN HistorialReproducciones ON Usuarios.UsuarioID = HistorialReproducciones.UsuarioID
    JOIN Canciones ON HistorialReproducciones.CancionID = Canciones.CancionID
    GROUP BY
        Usuarios.UsuarioID,
        Usuarios.Nombre,
        Usuarios.TipoSuscripcion
)
SELECT
    Nombre,
    TipoSuscripcion,
    ROUND(PromedioMinutos,2) AS PromedioDuracionMinutos
FROM UsuariosActivos
WHERE CancionesDistintas >= 3;

-- Punto 4 

WITH ReproduccionesDiarias AS
(
    SELECT CONVERT(VARCHAR(10),FechaReproduccion,23) AS Fecha,COUNT(*) AS TotalReproducciones FROM HistorialReproducciones
    WHERE FechaReproduccion >= DATEADD(MONTH,-1,GETDATE())
    GROUP BY CONVERT(VARCHAR(10),FechaReproduccion,23)
),
PromedioGeneral AS
(
    SELECT AVG(TotalReproducciones * 1.0) AS Media
    FROM ReproduccionesDiarias
)
SELECT ReproduccionesDiarias.Fecha,ReproduccionesDiarias.TotalReproducciones FROM ReproduccionesDiarias 
cross join PromedioGeneral 
WHERE ReproduccionesDiarias.TotalReproducciones > PromedioGeneral.Media -- Filtro
ORDER BY ReproduccionesDiarias.Fecha;

-- Punto 5 Que es nonclustered

