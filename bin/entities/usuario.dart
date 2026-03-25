import 'package:mysql1/mysql1.dart';
import '../utils/utils.dart'; //los dos puntos son para salir de la carpeta entities donde se encuentra usuario.dart

class Usuario { //El main recoge los datos y la clase los comprueba para decidir sobre ellos
  int? idusuario;
  String? nombre;

  String? nick;
  String? password;

  Usuario(this.idusuario, this.nombre, this.nick, this.password); //Este es el constructor

  static Future<bool> registro(Map<String,String>datos) async { //Cuando no necesita argumentos es por que no necesita datos del exterior, en este caso sí que son necesarios,
                                                                // porque el usuario tiene que meter datos desde fuera.
    MySqlConnection conn = await DataBase.obtenerConexion();
    var respuesta = await conn.query('SELECT * FROM users WHERE nick = ?', [datos['nick']]);
    bool existe = respuesta.isNotEmpty;
    if(existe){ 
      //Como el usuario ya existe, no lo registramos
      await conn.close();
      return false; //Devuelve false porque cuando yo llame a este método me interesa saber si se ha hecho el registro o no
    }
    //Como el usuario no existe, se registra
    await conn.query('INSERT INTO users (nombre, nick, password) VALUES(?, ?, ?)', 
    [datos['nombre'],datos['nick'],datos['password']]
    );
    await conn.close(); //Creo el usuario de la sesión y devuelvo true
    return true; //En este caso devuelve true porque sí ha hecho el registro
    
  }

  
  
  }
//Las propiedades y los métodos pueden ser estáticos
//Significa que no corresponde a los objetos, yo puedo llamar a una propiedad o método estático sin crear el objeto de esa clase
//podemos acceder a ellos sin crear un objeto de esa clase