import 'package:mysql1/mysql1.dart';

abstract class DataBase {
  static final String _host = "localhost";
  static final int _port = 3306;
  static final String _user = "root";
  static final String _dbName = "miproyectozelda";
  

  static Future<void> instalacion() async {
    var settings = ConnectionSettings(
        host: _host, 
        port: _port,
        user: _user
    );

    MySqlConnection conn = await MySqlConnection.connect(settings);
    await conn.query("CREATE DATABASE IF NOT EXISTS $_dbName");
    await conn.query("USE $_dbName");
    await crearTablaUsers(conn);
    await crearTablaZelda(conn);
    await crearTablaUsersZelda(conn);
    await conn.close();
  }

  static Future<MySqlConnection> obtenerConexion() async { 
    var settings = ConnectionSettings(
        host: _host, 
        port: _port,
        user: _user,
        db: _dbName
    );
    return await MySqlConnection.connect(settings);
  }

  static Future<void> crearTablaUsers(MySqlConnection conn) async {
    
    await conn.query("""CREATE TABLE IF NOT EXISTS users(
        id INT PRIMARY KEY AUTO_INCREMENT, 
        nombre VARCHAR(20) NOT NULL, 
        nick VARCHAR(20) NOT NULL UNIQUE, 
        password VARCHAR(20) NOT NULL,
        navi_nombre VARCHAR(50) DEFAULT NULL,
        navi_color VARCHAR(20) DEFAULT NULL)""");
  }

 
  static Future<bool> actualizarNavi(String nick, String naviNombre, String naviColor) async {
    MySqlConnection conn = await obtenerConexion();
    try {
      var result = await conn.query(
        'UPDATE users SET navi_nombre = ?, navi_color = ? WHERE nick = ?',
        [naviNombre, naviColor, nick],
      );
      await conn.close();
      return result.affectedRows! > 0;
    } catch (e) {
      print("Error en BD al actualizar Navi: $e");
      await conn.close();
      return false;
    }
  }

  static Future<void> crearTablaZelda(MySqlConnection conn) async {
    await conn.query("""CREATE TABLE IF NOT EXISTS mundoZelda(
        id INT PRIMARY KEY AUTO_INCREMENT, 
        nombre VARCHAR(60) NOT NULL, 
        descripcion1 VARCHAR(60) NOT NULL, 
        descripcion2 VARCHAR(60) NOT NULL)""");
  }

  static Future<void> crearTablaUsersZelda(MySqlConnection conn) async {
    await conn.query("""CREATE TABLE IF NOT EXISTS usuariozelda(
        id INT PRIMARY KEY AUTO_INCREMENT, 
        idusuarioszelda INT NOT NULL, 
        idusuarios INT NOT NULL)""");
  }
}