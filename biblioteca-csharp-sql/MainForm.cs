using System;
using System.Collections.Generic;
using System.Drawing;
using System.Windows.Forms;
using nsConexionSQL;

namespace Practica_Evaluacion_Jere
{
	public partial class MainForm : Form
	{
		private ConexionSQL db;
		public MainForm()
		{
			InitializeComponent();
		}

		void MainFormLoad(object sender, EventArgs e)
		{
			// Cambiar por el nombre de tu instancia de SQL Server
			db = new ConexionSQL("Biblioteca", @"TU_SERVIDOR\SQLEXPRESS");
			cargarLibro();
		}
		void cargarLibro()
		{
			db.LlenarGrid(dgvLibros, "exec sp_listar_libros");
		}
		void DgvLibrosCellClick(object sender, DataGridViewCellEventArgs e)
		{
			if (e.RowIndex < 0) return;
			DataGridViewRow fila = dgvLibros.Rows[e.RowIndex];

			txtId.Text = fila.Cells["lib_id"].Value.ToString();
			txtTitulo.Text = fila.Cells["lib_titulo"].Value.ToString();
			txtAutor.Text = fila.Cells["lib_autor"].Value.ToString();
			txtEditorial.Text = fila.Cells["lib_editorial"].Value.ToString();
			txtPaginas.Text = fila.Cells["lib_paginas"].Value.ToString();
			chkDisponible.Checked = Convert.ToInt32(fila.Cells["lib_disponible"].Value) == 1;
		}
		bool campoValidos()
		{
			if (txtTitulo.Text.Trim() == "" ||
			    txtAutor.Text.Trim() == "" ||
			    txtEditorial.Text.Trim() == "" ||
			    txtPaginas.Text.Trim() == "")
			{
				MessageBox.Show("Titulo, Autor, Editorial y Pagina son obligatorios.", "Atención",
				                MessageBoxButtons.OK, MessageBoxIcon.Warning);
				return false;
			}
			int paginas;
			if (!int.TryParse(txtPaginas.Text, out paginas) || paginas <= 0)
			{
				MessageBox.Show("La cantidad de paginas debe ser un numero mayor a 0.", "Atencion",
				                MessageBoxButtons.OK, MessageBoxIcon.Warning);
				return false;
			}
			return true;
		}
		void limpiar()
		{
			txtId.Text = "";
			txtTitulo.Text = "";
			txtAutor.Text = "";
			txtEditorial.Text = "";
			txtPaginas.Text = "";
			chkDisponible.Checked = false;
		}
		void btnAgregarClick(object sender, EventArgs e)
		{
			if (!campoValidos()) return;
			string sql = "exec sp_ingresar_libros '" + txtTitulo.Text
				+ "','" + txtAutor.Text
				+ "','" + txtEditorial.Text
				+ "'," + txtPaginas.Text
				+ "," + (chkDisponible.Checked ? 1 : 0);
			int filas = db.EjecutarComandoSQL(sql);
			if (filas > 0)
			{
				MessageBox.Show("El libro se agrego correctamente");
				cargarLibro();
				limpiar();
			}
		}
		void BtnLimpiarClick(object sender, EventArgs e)
		{
			limpiar();
		}
		void BtnEliminarClick(object sender, EventArgs e)
		{
			if (txtId.Text == "")
			{
				MessageBox.Show("Primero seleccione un libro de la grilla.");
				return;
			}
			DialogResult respuesta = MessageBox.Show("Esta seguro de borrar el libro " + txtTitulo.Text + "?", "Confirmar", MessageBoxButtons.YesNo, MessageBoxIcon.Question);
			if (respuesta == DialogResult.Yes)
			{
				int filas = db.EjecutarComandoSQL("exec sp_eliminar_libro " + txtId.Text);
				if (filas > 0)
				{
					MessageBox.Show("Libro Eliminado");
					cargarLibro();
					limpiar();
				}
			}
		}
		void BtnModificarClick(object sender, EventArgs e)
		{
			if (txtId.Text == "")
			{
				MessageBox.Show("Primero seleccione un libro de la grilla.");
				return;
			}
			if (!campoValidos()) return;
			string sql = "exec sp_modificar_libros " + txtId.Text
				+ ",'" + txtTitulo.Text
				+ "','" + txtAutor.Text
				+ "','" + txtEditorial.Text
				+ "'," + txtPaginas.Text
				+ "," + (chkDisponible.Checked ? 1 : 0);
			int filas = db.EjecutarComandoSQL(sql);
			if (filas > 0)
			{
				MessageBox.Show("El libro se ha modificado correctamente");
				cargarLibro();
				limpiar();
			}
		}
		void BtnBuscarClick(object sender, EventArgs e)
		{
			db.LlenarGrid(dgvLibros, "exec sp_buscar_libro '" + txtBuscar.Text + "'");
		}
	}
}
