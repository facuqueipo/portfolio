using System;
using System.Data;
using System.Data.SqlClient;
using System.Windows.Forms;

namespace nsConexionSQL
{
	/// <summary>
	/// Clase de conexión a SQL Server usada por el formulario.
	/// Nota: en el proyecto original esta clase estaba enlazada desde
	/// fuera de la carpeta del proyecto; acá está recreada con la
	/// misma interfaz (constructor, LlenarGrid y EjecutarComandoSQL).
	/// </summary>
	public class ConexionSQL
	{
		private readonly string cadenaConexion;

		public ConexionSQL(string baseDatos, string servidor)
		{
			cadenaConexion = "Server=" + servidor +
			                 ";Database=" + baseDatos +
			                 ";Integrated Security=True";
		}

		/// <summary>
		/// Ejecuta una consulta y carga el resultado en la grilla.
		/// </summary>
		public void LlenarGrid(DataGridView grilla, string sql)
		{
			try
			{
				using (SqlConnection conexion = new SqlConnection(cadenaConexion))
				using (SqlDataAdapter adaptador = new SqlDataAdapter(sql, conexion))
				{
					DataTable tabla = new DataTable();
					adaptador.Fill(tabla);
					grilla.DataSource = tabla;
				}
			}
			catch (Exception ex)
			{
				MessageBox.Show("Error al consultar la base de datos: " + ex.Message,
				                "Error", MessageBoxButtons.OK, MessageBoxIcon.Error);
			}
		}

		/// <summary>
		/// Ejecuta un comando (INSERT, UPDATE, DELETE o un procedimiento
		/// almacenado) y devuelve la cantidad de filas afectadas.
		/// </summary>
		public int EjecutarComandoSQL(string sql)
		{
			try
			{
				using (SqlConnection conexion = new SqlConnection(cadenaConexion))
				using (SqlCommand comando = new SqlCommand(sql, conexion))
				{
					conexion.Open();
					return comando.ExecuteNonQuery();
				}
			}
			catch (Exception ex)
			{
				MessageBox.Show("Error al ejecutar el comando: " + ex.Message,
				                "Error", MessageBoxButtons.OK, MessageBoxIcon.Error);
				return 0;
			}
		}
	}
}
