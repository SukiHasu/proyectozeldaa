import '../entities/usuario.dart';
import 'utils.dart';
import 'package:mysql1/mysql1.dart';


abstract class Sesion {
  static Usuario? usuario;

   static Future <bool> login (String nick, String password)async{

MySqlConnection conn = await DataBase.obtenerConexion();
var respuesta = await conn.query(
  'SELECT * FROM users WHERE nick = ?',
  [nick],
);

bool noExiste = respuesta.isEmpty;
if (noExiste || respuesta.first[3] != password){
  // si no existe o contraseña no coincide, devuelve false
   await conn.close();
   return false;
}
// como el usuarui existe y contraseña correcta, devuelve true, tambien añadido a la navi y su color
await conn.close();
usuario=Usuario(
  respuesta.first[0],
  respuesta.first[1],
  respuesta.first[2],
  respuesta.first[3],
  respuesta.first[4],
  respuesta.first[5]
  );
return true;



  }
  
}
