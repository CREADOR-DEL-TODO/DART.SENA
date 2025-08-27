import 'dart:io';

class archivo {
  String nombre;
  double tamanoMb;
  String tipo;
  DateTime fechaCreacion;
  String ruta;

  archivo(this.nombre, this.tamanoMb, this.tipo, this.ruta)
      : fechaCreacion = DateTime.now();

  @override
  String toString() {
    return '$nombre | ${tamanoMb.toStringAsFixed(2)} mb | $tipo | ${fechaCreacion.toLocal()} | $ruta';
  }
}

void main() {
  List<archivo> archivos = [];

  while (true) {
    print('\n📂 gestor chill de archivos');
    print('1) agregar archivo');
    print('2) ver archivos');
    print('3) buscar por nombre');
    print('4) buscar por tipo');
    print('5) calcular espacio usado');
    print('6) ordenar por fecha');
    print('7) ordenar por tamano');
    print('8) mover archivo entre carpetas');
    print('9) ver agrupados por carpeta');
    print('0) salir');
    stdout.write('opcion: ');
    String op = stdin.readLineSync() ?? '';

    if (op == '1') {
      stdout.write('nombre: ');
      String nombre = stdin.readLineSync() ?? '';

      stdout.write('tamano (mb): ');
      double tamMb = double.parse((stdin.readLineSync() ?? '0').replaceAll(',', '.'));

      stdout.write('tipo (doc, img, video, audio, otro o extension): ');
      String tipo = (stdin.readLineSync() ?? '').toLowerCase().trim();

      stdout.write('ruta (ej: /documentos, /fotos): ');
      String ruta = stdin.readLineSync() ?? '/';

      archivos.add(archivo(nombre, tamMb, tipo, ruta));
      print('archivo agregado');

    } else if (op == '2') {
      if (archivos.isEmpty) {
        print('(no hay archivos)');
      } else {
        print('\narchivos:');
        for (int i = 0; i < archivos.length; i++) {
          print('#$i  ${archivos[i]}');
        }
      }

    } else if (op == '3') {
      stdout.write('buscar nombre (contiene): ');
      String q = (stdin.readLineSync() ?? '').toLowerCase();
      List<archivo> res = archivos.where((a) => a.nombre.toLowerCase().contains(q)).toList();

      if (res.isEmpty) {
        print('sin resultados');
      } else {
        print('\nresultados por nombre:');
        for (final a in res) {
          print(a);
        }
      }

    } else if (op == '4') {
      stdout.write('tipo a buscar (ej: img, doc, pdf): ');
      String t = (stdin.readLineSync() ?? '').toLowerCase().trim();
      List<archivo> res = archivos.where((a) => a.tipo == t).toList();

      if (res.isEmpty) {
        print('sin resultados');
      } else {
        print('\nresultados por tipo ($t):');
        for (final a in res) {
          print(a);
        }
      }

    } else if (op == '5') {
      double total = archivos.fold(0, (sum, a) => sum + a.tamanoMb);
      print('espacio usado: ${total.toStringAsFixed(2)} mb');

    } else if (op == '6') {
      if (archivos.length < 2) {
        print('no hay suficientes archivos para ordenar');
      } else {
        stdout.write('orden (asc / desc): ');
        String ord = (stdin.readLineSync() ?? 'asc').toLowerCase().trim();
        archivos.sort((a, b) => a.fechaCreacion.compareTo(b.fechaCreacion));
        if (ord == 'desc') archivos = archivos.reversed.toList();
        print('ordenados por fecha ($ord). usa opcion 2 para verlos');
      }

    } else if (op == '7') {
      if (archivos.length < 2) {
        print('no hay suficientes archivos para ordenar');
      } else {
        stdout.write('orden (asc / desc): ');
        String ord = (stdin.readLineSync() ?? 'asc').toLowerCase().trim();
        archivos.sort((a, b) => a.tamanoMb.compareTo(b.tamanoMb));
        if (ord == 'desc') archivos = archivos.reversed.toList();
        print('ordenados por tamano ($ord). usa opcion 2 para verlos');
      }

    } else if (op == '8') {
      if (archivos.isEmpty) {
        print('no hay archivos para mover');
      } else {
        print('\nelige un archivo a mover:');
        for (int i = 0; i < archivos.length; i++) {
          print('#$i  ${archivos[i]}');
        }
        stdout.write('indice: ');
        int idx = int.tryParse(stdin.readLineSync() ?? '') ?? -1;
        if (idx >= 0 && idx < archivos.length) {
          stdout.write('nueva ruta (ej: /descargas, /fotos, /vacaciones): ');
          String nuevaRuta = stdin.readLineSync() ?? '/';
          archivos[idx].ruta = nuevaRuta;
          print('archivo movido a $nuevaRuta');
        } else {
          print('indice no valido');
        }
      }

    } else if (op == '9') {
      if (archivos.isEmpty) {
        print('(no hay archivos)');
      } else {
        Map<String, List<archivo>> porCarpeta = {};
        for (final a in archivos) {
          porCarpeta[a.ruta] = porCarpeta[a.ruta] ?? [];
          porCarpeta[a.ruta]!.add(a);
        }
        print('\narchivos agrupados por carpeta:');
        for (final ruta in porCarpeta.keys) {
          print('[$ruta]');
          for (final a in porCarpeta[ruta]!) {
            print(' - $a');
          }
        }
      }

    } else if (op == '0') {
      print('hasta luego ');
      break;

    } else {
      print('opcion no valida');
    }
  }
}