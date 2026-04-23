import "dart:io";
import "entities/entities.dart";
import 'utils/utils.dart';

void main() async {
  await DataBase.instalacion();
  String menu = Navegacion.inicio;

  while (true) {
    switch (menu) {
      case "principal":
        menu = Navegacion.principal();
        break;

      case "registro":
        menu = await Navegacion.registro();
        break;

      case "login":
        menu = await Navegacion.login();
        break;

      case "home":
        menu = Navegacion.home();
        break;

      case "buscar_criaturas":
       
        menu = await Navegacion.consultarApi("monsters");
        break;

      case "buscar_equipo":
      
        menu = await Navegacion.consultarApi("equipment");
        break;

      case "buscar_tesoros":
      
        menu = await Navegacion.consultarApi("treasure");
        break;

      case "crearNavi":
        Navi navi = Navi();
        navi.crearNavi();

        bool guardado = await DataBase.actualizarNavi(
          Sesion.usuario!.nick!,
          navi.nombre!,
          navi.color!,
        );

        if (guardado) {
          Sesion.usuario!.naviNombre = navi.nombre;
          Sesion.usuario!.naviColor = navi.color;
          print("✅ Vinculación con ${Sesion.usuario!.nombre} exitosa.");
        } else {
          print("❌ Error: No se pudo guardar el Navi en la base de datos.");
        }

        menu = "home";
        break;
    }

    if (menu == "salir") {
      print("Has elegido salir, bye bye!!");
      break;
    }
  }
}
