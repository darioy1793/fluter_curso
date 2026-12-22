import 'package:flutter/material.dart';
import 'package:ejercicio5_curso/logica/curso.dart';

class ResultadoScreen extends StatelessWidget {
  final List<Estudiante> estudiantes;
  final Estadisticas estadisticas;
  final List<Estudiante> ranking;

  const ResultadoScreen(this.estudiantes, this.estadisticas, this.ranking, {super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(title: const Text("Resultados del curso")),
        body: TabBarView(
          children: [
            pestanaListado(),
            pestanaEstadisticas(),
            pestanaRanking(),
          ],
        ),
        bottomNavigationBar: const SafeArea(
          child: TabBar(
            tabs: [
              Tab(icon: Icon(Icons.list), text: "Listado"),
              Tab(icon: Icon(Icons.bar_chart), text: "Estadísticas"),
              Tab(icon: Icon(Icons.emoji_events), text: "Ranking"),
            ],
          ),
        ),
      ),
    );
  }

  Color colorEstado(String estado) {
    if (estado == "Aprobado") {
      return Colors.green.shade800;
    } else if (estado == "Supletorio") {
      return Colors.orange.shade900;
    } else {
      return Colors.red.shade800;
    }
  }

  // Pestaña 1
  Widget pestanaListado() {
    return ListView.builder(
      padding: const EdgeInsets.all(10),
      itemCount: estudiantes.length,
      itemBuilder: (context, index) {
        Estudiante e = estudiantes[index];
        return Card(
          child: ListTile(
            leading: Icon(Icons.person, color: colorEstado(e.estado)),
            title: Text(e.nombre),
            subtitle: Text(
              e.estado,
              style: TextStyle(color: colorEstado(e.estado), fontWeight: FontWeight.bold),
            ),
            trailing: Text(e.promedio.toStringAsFixed(2), style: const TextStyle(fontSize: 18)),
          ),
        );
      },
    );
  }

  Widget pestanaEstadisticas() {
    return ListView(
      padding: const EdgeInsets.all(10),
      children: [
        dato("Promedio del curso", estadisticas.promedio.toStringAsFixed(2)),
        dato("Nota máxima", estadisticas.maxima.toStringAsFixed(2)),
        dato("Nota mínima", estadisticas.minima.toStringAsFixed(2)),
        dato("Porcentaje de aprobados", "${estadisticas.porcentajeAprobados.toStringAsFixed(2)}%"),
        dato("Desviación estándar", estadisticas.desviacion.toStringAsFixed(2)),
      ],
    );
  }

  Widget dato(String titulo, String valor) {
    return Card(
      child: ListTile(
        title: Text(titulo),
        trailing: Text(valor, style: const TextStyle(fontSize: 18)),
      ),
    );
  }

  
  Widget pestanaRanking() {
    return ListView.builder(
      padding: const EdgeInsets.all(10),
      itemCount: ranking.length,
      itemBuilder: (context, index) {
        Estudiante e = ranking[index];
        return Card(
          child: ListTile(
            leading: CircleAvatar(child: Text("${index + 1}")),
            title: Text(e.nombre),
            trailing: Text(e.promedio.toStringAsFixed(2), style: const TextStyle(fontSize: 18)),
          ),
        );
      },
    );
  }
}
