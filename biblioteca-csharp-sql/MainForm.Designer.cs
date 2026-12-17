/*
 * Created by SharpDevelop.
 * User: Facundo
 * Date: 27/10/2026
 * Time: 12:55
 * 
 * To change this template use Tools | Options | Coding | Edit Standard Headers.
 */
namespace Practica_Evaluacion_Jere
{
	partial class MainForm
	{
		/// <summary>
		/// Designer variable used to keep track of non-visual components.
		/// </summary>
		private System.ComponentModel.IContainer components = null;
		
		/// <summary>
		/// Disposes resources used by the form.
		/// </summary>
		/// <param name="disposing">true if managed resources should be disposed; otherwise, false.</param>
		protected override void Dispose(bool disposing)
		{
			if (disposing) {
				if (components != null) {
					components.Dispose();
				}
			}
			base.Dispose(disposing);
		}
		
		/// <summary>
		/// This method is required for Windows Forms designer support.
		/// Do not change the method contents inside the source code editor. The Forms designer might
		/// not be able to load this method if it was changed manually.
		/// </summary>
		private void InitializeComponent()
		{
			this.dgvLibros = new System.Windows.Forms.DataGridView();
			this.txtId = new System.Windows.Forms.TextBox();
			this.txtTitulo = new System.Windows.Forms.TextBox();
			this.txtAutor = new System.Windows.Forms.TextBox();
			this.txtEditorial = new System.Windows.Forms.TextBox();
			this.txtPaginas = new System.Windows.Forms.TextBox();
			this.chkDisponible = new System.Windows.Forms.CheckBox();
			this.btnAgregar = new System.Windows.Forms.Button();
			this.btnModificar = new System.Windows.Forms.Button();
			this.btnEliminar = new System.Windows.Forms.Button();
			this.btnLimpiar = new System.Windows.Forms.Button();
			this.btnBuscar = new System.Windows.Forms.Button();
			this.txtBuscar = new System.Windows.Forms.TextBox();
			((System.ComponentModel.ISupportInitialize)(this.dgvLibros)).BeginInit();
			this.SuspendLayout();
			// 
			// dgvLibros
			// 
			this.dgvLibros.AllowUserToAddRows = false;
			this.dgvLibros.Location = new System.Drawing.Point(318, 11);
			this.dgvLibros.MultiSelect = false;
			this.dgvLibros.Name = "dgvLibros";
			this.dgvLibros.ReadOnly = true;
			this.dgvLibros.RowTemplate.Height = 24;
			this.dgvLibros.SelectionMode = System.Windows.Forms.DataGridViewSelectionMode.FullRowSelect;
			this.dgvLibros.Size = new System.Drawing.Size(495, 236);
			this.dgvLibros.TabIndex = 0;
			this.dgvLibros.CellClick += new System.Windows.Forms.DataGridViewCellEventHandler(this.DgvLibrosCellClick);
			// 
			// txtId
			// 
			this.txtId.Location = new System.Drawing.Point(13, 13);
			this.txtId.Name = "txtId";
			this.txtId.ReadOnly = true;
			this.txtId.Size = new System.Drawing.Size(100, 22);
			this.txtId.TabIndex = 1;
			// 
			// txtTitulo
			// 
			this.txtTitulo.Location = new System.Drawing.Point(13, 42);
			this.txtTitulo.Name = "txtTitulo";
			this.txtTitulo.Size = new System.Drawing.Size(299, 22);
			this.txtTitulo.TabIndex = 2;
			// 
			// txtAutor
			// 
			this.txtAutor.Location = new System.Drawing.Point(13, 71);
			this.txtAutor.Name = "txtAutor";
			this.txtAutor.Size = new System.Drawing.Size(299, 22);
			this.txtAutor.TabIndex = 3;
			// 
			// txtEditorial
			// 
			this.txtEditorial.Location = new System.Drawing.Point(13, 100);
			this.txtEditorial.Name = "txtEditorial";
			this.txtEditorial.Size = new System.Drawing.Size(299, 22);
			this.txtEditorial.TabIndex = 4;
			// 
			// txtPaginas
			// 
			this.txtPaginas.Location = new System.Drawing.Point(12, 128);
			this.txtPaginas.Name = "txtPaginas";
			this.txtPaginas.Size = new System.Drawing.Size(101, 22);
			this.txtPaginas.TabIndex = 5;
			// 
			// chkDisponible
			// 
			this.chkDisponible.Location = new System.Drawing.Point(12, 157);
			this.chkDisponible.Name = "chkDisponible";
			this.chkDisponible.Size = new System.Drawing.Size(104, 24);
			this.chkDisponible.TabIndex = 6;
			this.chkDisponible.Text = "Disponible?";
			this.chkDisponible.UseVisualStyleBackColor = true;
			// 
			// btnAgregar
			// 
			this.btnAgregar.Location = new System.Drawing.Point(12, 188);
			this.btnAgregar.Name = "btnAgregar";
			this.btnAgregar.Size = new System.Drawing.Size(75, 30);
			this.btnAgregar.TabIndex = 7;
			this.btnAgregar.Text = "Agregar";
			this.btnAgregar.UseVisualStyleBackColor = true;
			this.btnAgregar.Click += new System.EventHandler(this.btnAgregarClick);
			// 
			// btnModificar
			// 
			this.btnModificar.Location = new System.Drawing.Point(93, 188);
			this.btnModificar.Name = "btnModificar";
			this.btnModificar.Size = new System.Drawing.Size(101, 30);
			this.btnModificar.TabIndex = 8;
			this.btnModificar.Text = "Modificar";
			this.btnModificar.UseVisualStyleBackColor = true;
			this.btnModificar.Click += new System.EventHandler(this.BtnModificarClick);
			// 
			// btnEliminar
			// 
			this.btnEliminar.Location = new System.Drawing.Point(13, 224);
			this.btnEliminar.Name = "btnEliminar";
			this.btnEliminar.Size = new System.Drawing.Size(75, 30);
			this.btnEliminar.TabIndex = 9;
			this.btnEliminar.Text = "Eliminar";
			this.btnEliminar.UseVisualStyleBackColor = true;
			this.btnEliminar.Click += new System.EventHandler(this.BtnEliminarClick);
			// 
			// btnLimpiar
			// 
			this.btnLimpiar.Location = new System.Drawing.Point(94, 224);
			this.btnLimpiar.Name = "btnLimpiar";
			this.btnLimpiar.Size = new System.Drawing.Size(100, 30);
			this.btnLimpiar.TabIndex = 10;
			this.btnLimpiar.Text = "Limpiar";
			this.btnLimpiar.UseVisualStyleBackColor = true;
			this.btnLimpiar.Click += new System.EventHandler(this.BtnLimpiarClick);
			// 
			// btnBuscar
			// 
			this.btnBuscar.Location = new System.Drawing.Point(199, 155);
			this.btnBuscar.Name = "btnBuscar";
			this.btnBuscar.Size = new System.Drawing.Size(83, 26);
			this.btnBuscar.TabIndex = 11;
			this.btnBuscar.Text = "Buscar";
			this.btnBuscar.UseVisualStyleBackColor = true;
			this.btnBuscar.Click += new System.EventHandler(this.BtnBuscarClick);
			// 
			// txtBuscar
			// 
			this.txtBuscar.Location = new System.Drawing.Point(162, 132);
			this.txtBuscar.Name = "txtBuscar";
			this.txtBuscar.Size = new System.Drawing.Size(149, 22);
			this.txtBuscar.TabIndex = 12;
			// 
			// MainForm
			// 
			this.AutoScaleDimensions = new System.Drawing.SizeF(8F, 16F);
			this.AutoScaleMode = System.Windows.Forms.AutoScaleMode.Font;
			this.ClientSize = new System.Drawing.Size(819, 267);
			this.Controls.Add(this.txtBuscar);
			this.Controls.Add(this.btnBuscar);
			this.Controls.Add(this.btnLimpiar);
			this.Controls.Add(this.btnEliminar);
			this.Controls.Add(this.btnModificar);
			this.Controls.Add(this.btnAgregar);
			this.Controls.Add(this.chkDisponible);
			this.Controls.Add(this.txtPaginas);
			this.Controls.Add(this.txtEditorial);
			this.Controls.Add(this.txtAutor);
			this.Controls.Add(this.txtTitulo);
			this.Controls.Add(this.txtId);
			this.Controls.Add(this.dgvLibros);
			this.Name = "MainForm";
			this.Text = "Practica Evaluacion Jere";
			this.Load += new System.EventHandler(this.MainFormLoad);
			((System.ComponentModel.ISupportInitialize)(this.dgvLibros)).EndInit();
			this.ResumeLayout(false);
			this.PerformLayout();
		}
		private System.Windows.Forms.TextBox txtBuscar;
		private System.Windows.Forms.Button btnBuscar;
		private System.Windows.Forms.Button btnLimpiar;
		private System.Windows.Forms.Button btnEliminar;
		private System.Windows.Forms.Button btnModificar;
		private System.Windows.Forms.Button btnAgregar;
		private System.Windows.Forms.CheckBox chkDisponible;
		private System.Windows.Forms.TextBox txtPaginas;
		private System.Windows.Forms.TextBox txtEditorial;
		private System.Windows.Forms.TextBox txtAutor;
		private System.Windows.Forms.TextBox txtTitulo;
		private System.Windows.Forms.TextBox txtId;
		private System.Windows.Forms.DataGridView dgvLibros;
	}
}
