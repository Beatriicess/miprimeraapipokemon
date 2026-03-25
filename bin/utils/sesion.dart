import '../entities/entities.dart';
import 'utils.dart';
import 'package:mysql1/mysql1.dart';
abstract class Sesion {
  static Usuario? usuario;

  static Future<bool> login(String nick, String password) async { //Al método login le mando el nick y el password
    MySqlConnection conn = await DataBase.obtenerConexion();
    var respuesta = await conn.query('SELECT * FROM users WHERE nick = ?', [nick]); //Busca en la tabla user un registro con lo que ha puesto el usuario
    bool noExiste = respuesta.isEmpty; //Si la respuesta está vacía, no existe, es true
    if(noExiste || respuesta.first[4] != password){ // Respuesta.first me refiero al primer registro, es el primer elemento de una lista
      //Como el usuario no existe o la contraseña no coincide, devolvemos false
      await conn.close();
      return false;
    }
    //Como el usuario existe y la contraseña coincide, devuelvo true
    await conn.close();
    usuario = Usuario(
      respuesta.first[0], 
      respuesta.first[1],
      respuesta.first[3],
      respuesta.first[4]
      );
    return true;
    
    }
}