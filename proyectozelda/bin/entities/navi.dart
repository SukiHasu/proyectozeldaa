import 'dart:io';
//creamos a navi, nuestra guia
class Navi {
  String? nombre;

  String? color;

  final Map<int, String> coloresDisponibles = {
    1: 'Azul',
    2: 'Amarillo',
    3: 'Rojo',
    4: 'Verde',
  };

  void crearNavi() {
    print('CREACIÓN DE NAVI');
    nombre = _solicitarNombre();
    color = _solicitarColor();
    _mostrarMensaje();
  }

  String _solicitarNombre() {
    String? nombreIngresado;

    do{
      stdout.writeln('Ingresa el nombre para tu hada Navi:');
      nombreIngresado = stdin.readLineSync();

      if (nombreIngresado == null || nombreIngresado.trim().isEmpty) {
        print('⚠️  El nombre no puede estar vacío. Intenta de nuevo.\n');
      }
    }while (nombreIngresado == null || nombreIngresado.trim().isEmpty);

    return nombreIngresado.trim();
  }
//puesto privado por probar
  String _solicitarColor() {
    int? opcionColor;

    while (opcionColor == null ||
        !coloresDisponibles.containsKey(opcionColor)) {
      print('Elige el numero del color de tu hada Navi:');
      print('  1. Azul');
      print('  2. Amarillo');
      print('  3. Rojo');
      print('  4. Verde');

      String? entrada = stdin.readLineSync();

      opcionColor = int.tryParse(entrada ?? '');

      if (opcionColor == null || !coloresDisponibles.containsKey(opcionColor)) {
        print('⚠️  Opción inválida. Elige un número del 1 al 4.');
      }
    }

    return coloresDisponibles[opcionColor]!;
  }
//mensaje bonito, emoticonos copiados y pegados de whatssap
  void _mostrarMensaje() {
    print('\n' + '═' * 40);
    print('🧚 ¡Tu hada Navi ha sido creada!');
    print('   Color: $color');
    print('═' * 40);
    print('\n   ✨ "Hey, listen $nombre!" ✨\n');
    print('═' * 40 + '\n');
  }
}