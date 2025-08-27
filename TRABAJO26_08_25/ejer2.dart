import 'dart:io';

void main() {
  print('evaluador de contraseñas ');

  stdout.write('escribe tu contraseña: ');
  String pass = stdin.readLineSync() ?? '';

  final rMayus = RegExp(r'[A-Z]');
  final rMinus = RegExp(r'[a-z]');
  final rNum = RegExp(r'[0-9]');
  final rEsp = RegExp(r'[^A-Za-z0-9]');

  bool largoOk = pass.length >= 8;
  bool mayus = rMayus.hasMatch(pass);
  bool minus = rMinus.hasMatch(pass);
  bool num = rNum.hasMatch(pass);
  bool esp = rEsp.hasMatch(pass);

  int puntos = (largoOk ? 1 : 0) + (mayus ? 1 : 0) + (minus ? 1 : 0) + (num ? 1 : 0) + (esp ? 1 : 0);

  String nivel;
  if (puntos <= 2) {
    nivel = 'débil ';
  } else if (puntos == 3) {
    nivel = 'media ';
  } else if (puntos == 4) {
    nivel = 'fuerte ';
  } else {
    nivel = 'muy fuerte';
  }

  List<String> mejoras = [];
  if (!largoOk) mejoras.add('usa al menos 8 caracteres');
  if (!mayus) mejoras.add('agrega alguna mayuscula (A-Z)');
  if (!minus) mejoras.add('mete minusculas (a-z)');
  if (!num) mejoras.add('ponle números (0-9)');
  if (!esp) mejoras.add('añade algún símbolo raro (!@#\$%&*)');

  print('\n--- resultado ---');
  print('longitud: ${pass.length}');
  print('mayusculas: ${mayus ? "sí" : "no"}');
  print('minusculas: ${minus ? "sí" : "no"}');
  print('numeros:    ${num ? "sí" : "no"}');
  print('especiales: ${esp ? "sí" : "no"}');
  print('fortaleza: $nivel');

  if (mejoras.isEmpty) {
    print('\nsugerencias: tu contraseña esta grosera, no hay nada que mejorar ');
  } else {
    print('\nsugerencias para subir de nivel:');
    for (var m in mejoras) {
      print('- $m');
    }
  }

  print('\neso es todo. ahora si, tu app esta full sellada ');
}