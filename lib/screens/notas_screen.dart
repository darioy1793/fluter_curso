import 'package:flutter/material.dart';
import 'package:ejercicio5_curso/logica/curso.dart';
import 'package:ejercicio5_curso/screens/resultado_screen.dart';

class NotasScreen extends StatelessWidget {
  NotasScreen({super.key});

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController notas = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Estadísticas de un curso")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: formKey,
          child: Column(
            children: [
              const Text("Escriba un estudiante por línea (mínimo 5)"),
              const SizedBox(height: 15),
              TextFormField(
                controller: notas,
                keyboardType: TextInputType.multiline,
                minLines: 8,
                maxLines: 15,
                decoration: const InputDecoration(
                  hintText: "Nombre;Nota1;Nota2;Nota3\nAna;9;8.5;10\nLuis;6;7;5.5",
                  border: OutlineInputBorder(),
                ),
                validator: (texto) {
                  if (texto!.trim().isEmpty) {
                    return "Ingrese las notas del curso";
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),
              FilledButton(
                onPressed: () => procesar(context),
                child: const Text("Procesar"),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void mostrarError(BuildContext context, String mensaje) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(mensaje)));
  }

  void procesar(BuildContext context) {
    if (!formKey.currentState!.validate()) {
      return;
    }

    List<String> lineas = notas.text.split("\n");
    List<Estudiante> estudiantes = [];

    for (int i = 0; i < lineas.length; i++) {
      
      if (lineas[i].trim().isEmpty) {
        continue;
      }
      String error = validarLinea(lineas[i]);
      if (error != "") {
        mostrarError(context, "Error en la línea ${i + 1}: $error");
        return;
      }
      estudiantes.add(crearEstudiante(lineas[i]));
    }

    if (estudiantes.length < 5) {
      mostrarError(context, "Debe ingresar al menos 5 estudiantes");
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ResultadoScreen(
          estudiantes,
          calcularEstadisticas(estudiantes),
          ordenarRanking(estudiantes),
        ),
      ),
    );
  }
}
