import 'dart:math';

class Estudiante {
  final String nombre;
  final List<double> notas;
  final double promedio;
  final String estado;

  const Estudiante(this.nombre, this.notas, this.promedio, this.estado);
}

class Estadisticas {
  final double promedio;
  final double maxima;
  final double minima;
  final double porcentajeAprobados;
  final double desviacion;

  const Estadisticas(
    this.promedio,
    this.maxima,
    this.minima,
    this.porcentajeAprobados,
    this.desviacion,
  );
}

double redondear(double valor) {
  // Se suma un valor mínimo porque 33.425 se guarda como 33.42499999...
  return (valor * 100 + 0.00001).round() / 100;
}


String validarLinea(String linea) {
  List<String> partes = linea.split(";");
  if (partes.length != 4) {
    return "use el formato Nombre;Nota1;Nota2;Nota3";
  }
  if (partes[0].trim().isEmpty) {
    return "falta el nombre";
  }
  for (int i = 1; i <= 3; i++) {
    double? nota = double.tryParse(partes[i].trim());
    if (nota == null) {
      return "la nota $i no es un número";
    }
    if (!(nota >= 0 && nota <= 10)) {
      return "la nota $i debe estar entre 0 y 10";
    }
  }
  return "";
}

// Convierte una línea (ya validada) en un Estudiante
Estudiante crearEstudiante(String linea) {
  List<String> partes = linea.split(";");
  List<double> notas = [];
  double suma = 0;
  for (int i = 1; i <= 3; i++) {
    double nota = double.parse(partes[i].trim());
    notas.add(nota);
    suma = suma + nota;
  }

  double promedio = redondear(suma / 3);
  String estado = "";
  if (promedio >= 7) {
    estado = "Aprobado";
  } else if (promedio >= 5) {
    estado = "Supletorio";
  } else {
    estado = "Reprobado";
  }
  return Estudiante(partes[0].trim(), notas, promedio, estado);
}

Estadisticas calcularEstadisticas(List<Estudiante> estudiantes) {
  int n = estudiantes.length;
  double suma = 0;
  double maxima = 0;
  double minima = 10;
  int aprobados = 0;

  for (Estudiante e in estudiantes) {
    suma = suma + e.promedio;
    if (e.estado == "Aprobado") {
      aprobados++;
    }
    for (double nota in e.notas) {
      if (nota > maxima) {
        maxima = nota;
      }
      if (nota < minima) {
        minima = nota;
      }
    }
  }
  double promedio = suma / n;

  // Desviación estándar de los promedios
  double sumaCuadrados = 0;
  for (Estudiante e in estudiantes) {
    double diferencia = e.promedio - promedio;
    sumaCuadrados = sumaCuadrados + diferencia * diferencia;
  }
  double desviacion = sqrt(sumaCuadrados / n);

  return Estadisticas(promedio, maxima, minima, aprobados * 100 / n, desviacion);
}

// Ordena con el método burbuja
List<Estudiante> ordenarRanking(List<Estudiante> estudiantes) {
  List<Estudiante> lista = [];
  for (Estudiante e in estudiantes) {
    lista.add(e);
  }

  for (int i = 0; i < lista.length - 1; i++) {
    for (int j = 0; j < lista.length - 1 - i; j++) {
      if (vaDespues(lista[j], lista[j + 1])) {
        Estudiante temporal = lista[j];
        lista[j] = lista[j + 1];
        lista[j + 1] = temporal;
      }
    }
  }
  return lista;
}

// true si "a" debe ir después de "b" en el ranking
bool vaDespues(Estudiante a, Estudiante b) {
  if (a.promedio == b.promedio) {
    return sinTildes(a.nombre).compareTo(sinTildes(b.nombre)) > 0;
  }
  return a.promedio < b.promedio;
}

// Para que "Álvaro" quede antes que "Beto"
String sinTildes(String texto) {
  return texto
      .toLowerCase()
      .replaceAll("á", "a")
      .replaceAll("é", "e")
      .replaceAll("í", "i")
      .replaceAll("ó", "o")
      .replaceAll("ú", "u");
}
