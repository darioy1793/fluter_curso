import 'package:flutter/material.dart';
import 'package:ejercicio5_curso/screens/notas_screen.dart';
/*Crea una aplicación que procese las notas de todo un curso ingresadas como texto.
Navegación:
• Pantalla 1: TextFormField multilínea donde cada línea tiene el formato Nombre;Nota1;Nota2;Nota3
• Pantalla 2 con pestañas inferiores: “Listado”, “Estadísticas” y “Ranking”
Requisitos:
2
• Convertir cada línea en un objeto de una clase Estudiante (nombre, notas, promedio,
estado)
• Listado: cada estudiante con su promedio y estado (Aprobado: 7 o más; Supletorio: de 5 a
6.99; Reprobado: menor a 5) con colores distintos
• Estadísticas: promedio del curso, nota máxima, nota mínima, porcentaje de aprobados y
desviación estándar:
𝜎 = √Σ𝑛
𝑘=1(𝑥𝑘 − 𝑥)̄ 2
𝑛
• Ranking: estudiantes ordenados por promedio de mayor a menor; en caso de empate, por
orden alfabético
• Validar cada línea (formato, 3 notas, valores entre 0 y 10) e indicar en un SnackBar el
número de línea con error
• Exigir al menos 5 estudiantes*/


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Estadísticas de un curso",
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      home: NotasScreen(),
    );
  }
}
