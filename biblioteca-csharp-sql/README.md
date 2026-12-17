# Biblioteca — C# Windows Forms + SQL Server

Aplicación de escritorio para gestionar los libros de una biblioteca,
desarrollada como trabajo final de Programación III
(E.E.T. N° 2 «Pbro. José María Colombo», Gualeguaychú).

![Pantalla principal](captura.png)

## Qué hace

- Lista los libros en una grilla (`DataGridView`) al abrir el formulario.
- **Agregar, modificar y eliminar** libros (título, autor, editorial,
  cantidad de páginas y disponibilidad), con validación de campos
  obligatorios y de páginas mayor a 0.
- **Buscar** por título o autor.
- Al hacer clic en una fila de la grilla, los datos se cargan en los
  campos para editarlos o borrarlos, con confirmación antes de eliminar.

## Cómo está hecho

- **C# Windows Forms** (.NET Framework) con una clase de conexión propia
  (`ConexionSQL`) basada en ADO.NET (`SqlConnection`, `SqlDataAdapter`,
  `SqlCommand`).
- **SQL Server**: toda la lógica de datos está en procedimientos
  almacenados (`sp_listar_libros`, `sp_ingresar_libros`,
  `sp_modificar_libros`, `sp_eliminar_libro`, `sp_buscar_libro`),
  que el formulario invoca con `EXEC`.

## Cómo probarlo

1. Ejecutar `Biblioteca.sql` en SQL Server para crear la base, la tabla
   `libros`, los procedimientos y datos de ejemplo.
2. En `MainForm.cs`, reemplazar `TU_SERVIDOR\SQLEXPRESS` por el nombre
   de tu instancia de SQL Server.
3. Abrir `Biblioteca.csproj` en Visual Studio o SharpDevelop y ejecutar.

> Nota: en el proyecto original, `ClassConexionSQL.cs` estaba enlazado
> desde fuera de la carpeta del proyecto y no viajaba en el ZIP; la
> versión incluida acá recrea esa clase con la misma interfaz que usa
> el formulario.
