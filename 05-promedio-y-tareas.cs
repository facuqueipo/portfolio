using System;
using System.Collections.Generic;
class Program { 
	static void Main() { 
		// A) PROMEDIO DE NOTAS 
		Console.WriteLine("=== PROMEDIO DE NOTAS ==="); 
		double[] notas = new double[5];
		double suma = 0; 
		for (int i = 0; i < 5; i++) { 
			Console.Write("Ingrese la nota " + (i + 1) + ": ");
			notas[i] = Convert.ToDouble(Console.ReadLine()); 
			suma += notas[i]; 
		} 
		Console.WriteLine("Promedio: " + (suma / 5)); 
		Console.WriteLine(); 
		// B) LISTA DE TAREAS 
		Console.WriteLine("=== LISTA DE TAREAS ==="); 
		List<string> tareas = new List<string>(); 
		string tarea;
		do {
			Console.Write("Ingrese una tarea (fin para terminar): ");
			tarea = Console.ReadLine(); 
			if (tarea.ToLower() != "fin") {
				tareas.Add(tarea); 
			}
		}while (tarea.ToLower() != "fin");
		Console.WriteLine("\nTareas registradas:");
		foreach (string item in tareas) {
			Console.WriteLine(item);
		} 
		Console.ReadKey(); 
	} 
}
