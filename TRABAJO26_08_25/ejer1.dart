import 'dart:io';

void main(List<String> args) {
  // pedir el valor del pedido
  print('ingresa el valor de la compra:');
  String? valor_compra = stdin.readLineSync();
  double valor_pedido = double.parse(valor_compra ?? '0');

  print('\nelige el tipo de servicio:');
  print('1. comida');
  print('2. farmacia');
  print('3. supermercado');
  stdout.write('opción: ');
  String? opcion_entrada = stdin.readLineSync();
  int tipo_servicio = int.parse(opcion_entrada ?? '0');

  String servicio = '';
  switch (tipo_servicio) {
    case 1:
      servicio = 'comida';
      break;
    case 2:
      servicio = 'farmacia';
      break;
    case 3:
      servicio = 'supermercado';
      break;
    default:
      servicio = 'servicio no disponible';
      break;
  }

  print('\n¿cómo estuvo el servicio?');
  print('1. excelente (20%)');
  print('2. bueno      (15%)');
  print('3. regular    (10%)');
  stdout.write('opción: ');
  String? califEntrada = stdin.readLineSync();
  int calificacion = int.parse(califEntrada ?? '0');

  double porcentaje = 0.0;
  switch (calificacion) {
    case 1:
      porcentaje = 0.20;
      break;
    case 2:
      porcentaje = 0.15;
      break;
    case 3:
      porcentaje = 0.10;
      break;
    default:
      porcentaje = 0.10;
      break;
  }

  double propina = valor_pedido * porcentaje;
  double total = valor_pedido + propina;

  String mensaje = '';
  switch (calificacion) {
    case 1:
      mensaje = 'ey chimba de servicio! te ganaste una buena tajada ';
      break;
    case 2:
      mensaje = 'todo bien mi hermano, gracias por el esfuerzo ';
      break;
    case 3:
      mensaje = 'gracias por el servicio, pero se puede mejorar mi socio';
      break;
    default:
      mensaje = 'gracias por la vuelta.';
  }

  print('\nresumen del pedido:');
  print('servicio: $servicio');
  print('valor del pedido: \$${valor_pedido.toStringAsFixed(2)}');
  print('propina sugerida (${(porcentaje * 100).toInt()}%): \$${propina.toStringAsFixed(2)}');
  print('total a pagar: \$${total.toStringAsFixed(2)}');
  print('comentario: $mensaje');
}