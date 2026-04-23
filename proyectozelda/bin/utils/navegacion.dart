import 'dart:io';
import '../entities/entities.dart';
import 'utils.dart';
import '../entities/zelda.dart';

abstract class Navegacion {
  static String inicio = "principal";

  static String principal() {
    String opcion;

    do {
      stdout.writeln("""Elige una opción:
    1. Iniciar sesión
    2. Registrarse
    3. Salir""");

      opcion = stdin.readLineSync() ?? "Error";

      if (opcion != "1" && opcion != "2" && opcion != "3") {
        stdout.writeln("Opción no válida");
      }
    } while (opcion != "1" && opcion != "2" && opcion != "3");

    if (opcion == "1") {
      return "login";
    } else if (opcion == "2") {
      return "registro";
    } else {
      return "salir";
    }
  }
//metodo registro
  static Future<String> registro() async {
    String nombre;
    String nick;
    String password;
    Map<String, String> datos = {};

    do {
      stdout.writeln("""Registro:Introduce tu nombre""");

      nombre = stdin.readLineSync() ?? "Error";

      stdout.writeln("Introduce tu nick");

      nick = stdin.readLineSync() ?? "Error";

      stdout.writeln("Introduce tu contraseña");

      password = stdin.readLineSync() ?? "Error";

      if (nombre.isEmpty || nick.isEmpty || password.isEmpty) {
        stdout.writeln("Ningún campo puede estar vacío");
      }

      if (password.length < 6) {
        stdout.writeln("""La contraseña no puede tener menos de 6 caracteres,
        da gracias a que no te pida sangre de unicornio, tu dni y
        la cuenta del banco de tu abuela""");
      }
    } while (nombre.isEmpty ||
        nick.isEmpty ||
        password.isEmpty ||
        password.length < 6);

    datos = {"nombre": nombre, "nick": nick, "password": password};

    bool registrado = await Usuario.registro(datos);

    if (registrado) {
      print("Te has registrado correctamente");

      return "principal";
    } else {
      print("El usuario ya existe crack, vuelve a intentarlo");

      return "registro";
    }
  }
//metodo login
  static Future<String> login() async {
    String nick;

    String password;

    do {
      stdout.writeln("""Login:

  Introduce tu nick"""); //separado lo leia mejor.

      nick = stdin.readLineSync() ?? "Error";

      stdout.writeln("Introduce tu contraseña");

      password = stdin.readLineSync() ?? "Error";

      if (nick.isEmpty || password.isEmpty) {
        stdout.writeln("Ningún campo puede estar vacío");
      }

      if (password.length < 6) {
        stdout.writeln("La contraseña no puede tener menos de 6 caracteres");
      }
    } while (nick.isEmpty || password.isEmpty || password.length < 6);

    bool logeado = await Sesion.login(nick, password);

    if (logeado) {
      print("Navi: ${Sesion.usuario!.nombre}!!");

      return "home";
    } else {
      print("Tu nick o contraseña son incorrectos, maquina");

      return "principal";
    }
  }

  

  static String home() {
    //porque es nulo
    String? opcion;
    Navi navi = Navi();
    if (Sesion.usuario!.naviNombre == null) {
      Sesion.usuario!.naviNombre = "Navi"; 
      //asignacion de nombre,para que no salga null si se crea el usuario por primera vez
    }

    stdout.writeln("""
${Sesion.usuario!.naviNombre}: ¿Por dónde te gustaría navegar?:
    1. Buscar información de criaturas
    2. Buscar información de equipamiento
    3. Buscar información de tesoros
    4. Crea tu Navi
    5. Salir""");

    opcion = stdin.readLineSync();

    switch (opcion) {
      case "1":
        return "buscar_criaturas";
      case "2":
        return "buscar_equipo";
      case "3":
        return "buscar_tesoros";
      case "4":
        return "crearNavi";
      case "5":
        return "salir";
      default:
        return "home";
    }
  }

  //hacr metodo para consultar a la api

  static Future<String> consultarApi(String categoria) async {
    List<Zelda> resultados = await Zelda.obtenerPorCategoria(categoria);
    if (resultados.isEmpty) {
      stdout.writeln("No se encontró información o hubo un error con la API.");
    } else {
      stdout.writeln("Se han encontrado ${resultados.length} elementos");

      for (var item in resultados) {
        stdout.writeln("ID: ${item.id}  NOMBRE: ${item.nombre?.toUpperCase()}");
        stdout.writeln("DESCRIPCIÓN: ${item.descripcion}");

        if (item.ataque != null || item.defensa != null) {
          stdout.writeln(" ATAQUE: ${item.ataque}  DEFENSA: ${item.defensa}");
        }
      }
    }
    //probe con boton enter por cambiar algo.Funciona con cualquiera, era por dar al menu mas chicha.
    stdout.writeln("Presiona ENTER para volver al menú principal...");
    stdin.readLineSync();
    return "home";
  }
}
