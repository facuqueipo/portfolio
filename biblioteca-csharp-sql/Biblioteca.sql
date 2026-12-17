-- Base de datos Biblioteca (SQL Server)
-- Script para crear la base, la tabla de libros y los procedimientos
-- almacenados que usa la aplicación C# Windows Forms.

CREATE DATABASE Biblioteca;
GO
USE Biblioteca;
GO

CREATE TABLE libros (
    lib_id INT IDENTITY(1,1) PRIMARY KEY NOT NULL,
    lib_titulo VARCHAR(255) NOT NULL,
    lib_autor VARCHAR(255) NOT NULL,
    lib_editorial VARCHAR(255) NOT NULL,
    lib_paginas INT NOT NULL,
    lib_disponible BIT NOT NULL DEFAULT 1
);
GO

CREATE PROCEDURE sp_listar_libros
AS
BEGIN
    SELECT lib_id, lib_titulo, lib_autor, lib_editorial, lib_paginas, lib_disponible
    FROM libros
    ORDER BY lib_titulo;
END;
GO

CREATE PROCEDURE sp_ingresar_libros
    @titulo VARCHAR(255),
    @autor VARCHAR(255),
    @editorial VARCHAR(255),
    @paginas INT,
    @disponible BIT
AS
BEGIN
    INSERT INTO libros (lib_titulo, lib_autor, lib_editorial, lib_paginas, lib_disponible)
    VALUES (@titulo, @autor, @editorial, @paginas, @disponible);
END;
GO

CREATE PROCEDURE sp_modificar_libros
    @id INT,
    @titulo VARCHAR(255),
    @autor VARCHAR(255),
    @editorial VARCHAR(255),
    @paginas INT,
    @disponible BIT
AS
BEGIN
    UPDATE libros
    SET lib_titulo = @titulo,
        lib_autor = @autor,
        lib_editorial = @editorial,
        lib_paginas = @paginas,
        lib_disponible = @disponible
    WHERE lib_id = @id;
END;
GO

CREATE PROCEDURE sp_eliminar_libro
    @id INT
AS
BEGIN
    DELETE FROM libros WHERE lib_id = @id;
END;
GO

CREATE PROCEDURE sp_buscar_libro
    @texto VARCHAR(255)
AS
BEGIN
    SELECT lib_id, lib_titulo, lib_autor, lib_editorial, lib_paginas, lib_disponible
    FROM libros
    WHERE lib_titulo LIKE '%' + @texto + '%'
       OR lib_autor LIKE '%' + @texto + '%';
END;
GO

-- Datos de ejemplo
INSERT INTO libros (lib_titulo, lib_autor, lib_editorial, lib_paginas, lib_disponible)
VALUES
('Don Quijote de la Mancha', 'Miguel de Cervantes', 'Planeta', 863, 1),
('Cien años de soledad', 'Gabriel García Márquez', 'Sudamericana', 471, 1),
('El principito', 'Antoine de Saint-Exupéry', 'Salamandra', 96, 0);
GO
