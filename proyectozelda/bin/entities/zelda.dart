import 'dart:convert';
import 'dart:math';
import '../utils/utils.dart';
import 'package:http/http.dart' as http;
import 'package:mysql1/mysql1.dart';

//clase para crear lo que busco de la api
class Zelda {
  int? id;
  String? nombre;
  String? descripcion;
  List<String>? localizaciones;
  List<String>? drops; // Para criaturas y tesoros
  int? ataque;        // Para equipamiento
  int? defensa;       // Para equipamiento

  String tableName = "compendio_zelda";

  Zelda({
    this.id,
    this.nombre,
    this.descripcion,
    this.localizaciones,
    this.drops,
    this.ataque,
    this.defensa,
  });

  Zelda.fromApi(Map<String, dynamic> data) {
    id = data['id'] ?? -1;
    nombre = data['name'] ?? "Desconocido";
    descripcion = data['description'] ?? "";
    
    
    
    localizaciones = data['common_locations'] != null 
        ? List<String>.from(data['common_locations']) 
        : [];
    
    drops = data['drops'] != null 
        ? List<String>.from(data['drops']) 
        : [];

    if (data['properties'] != null) {
      ataque = data['properties']['attack'] ?? 0;
      defensa = data['properties']['defense'] ?? 0;
    }
  } //expuesto y recogido de la propia api

  
  static Future<List<Zelda>> obtenerPorCategoria(String categoria) async {
    // Categorí válida: creatures, equipment, treasure
    var url = Uri.parse("https://botw-compendium.herokuapp.com/api/v3/compendium/category/$categoria");
    var response = await http.get(url);

    if (response.statusCode == 200) {
      var jsonResponse = jsonDecode(response.body);
      List<dynamic> dataList = jsonResponse['data'];
      
      return dataList.map((item) => Zelda.fromApi(item)).toList();
    }
    return [];
  }

//metodo para equipamiento
  int valorarObjeto() {
    int base = (ataque ?? 0) + (defensa ?? 0);
    if (base == 0) base = 10; 
    
    return Random().nextInt(base * 5 + 1);
  }
}