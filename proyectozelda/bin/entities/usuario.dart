import 'package:mysql1/mysql1.dart';
import '../utils/utils.dart';

class Usuario {
  int? idusuario;
  String? nombre;
  String? nick;
  String? password;
  // Nuevos campos para Navi
  String? naviNombre;
  String? naviColor;

  Usuario(this.idusuario, this.nombre, this.nick, this.password,this.naviNombre, this.naviColor);

  static Future<bool> registro(Map<String, String> datos) async {
    MySqlConnection conn = await DataBase.obtenerConexion();

    var respuesta = await conn.query('SELECT * FROM users WHERE nick= ?', [datos['nick']]);
    
    if (respuesta.isNotEmpty) {
      await conn.close();
      return false;
    }

    await conn.query(
      'INSERT INTO users (nombre, nick, password) VALUES (?, ?, ?)',
      [datos['nombre'], datos['nick'], datos['password']],
    );
    
    await conn.close();
    return true;
  }

  static Future<bool> actualizarNavi(String nick, String naviNombre, String naviColor) async {
  MySqlConnection conn = await DataBase.obtenerConexion();
  try {
    var result = await conn.query(
      'UPDATE users SET navi_nombre = ?, navi_color = ? WHERE nick = ?',
      [naviNombre, naviColor, nick],
    );
    await conn.close();
    return result.affectedRows! > 0;
  } catch (e) {
    print("Error al guardar Navi: $e");
    await conn.close();
    return false;
  }
}
}//no voy a mentir, es de pokemon