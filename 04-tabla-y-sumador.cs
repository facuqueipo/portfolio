using System;

class Program
{
    static void Main()
    {
        // A) TABLA DE MULTIPLICAR
        Console.WriteLine("=== TABLA DE MULTIPLICAR ===");
        Console.Write("Ingrese un numero: ");
        int numero = Convert.ToInt32(Console.ReadLine());
        for (int i = 1; i <= 10; i++)
        {
            Console.WriteLine(numero + " x " + i + " = " + (numero * i));
        }
        Console.WriteLine();

        // B) SUMADOR
        Console.WriteLine("=== SUMADOR ===");
        int suma = 0;
        while (true)
        {
            Console.Write("Ingrese un numero (0 para terminar): ");
            int valor = Convert.ToInt32(Console.ReadLine());
            if (valor == 0)
            {
                break;
            }
            suma += valor;
        }
        Console.WriteLine("La suma total es: " + suma);
        Console.ReadKey();
    }
}
