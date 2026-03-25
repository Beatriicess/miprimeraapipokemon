import 'package:mysql1/mysql1.dart';

abstract class DataBase {
  //Las clases abstractas impiden crear objetos de esa clase (INSTANCIAR -> CREAR OBJETOS)
  //Un método es estático significa que podemos utilizarlos o ejercutarlos sin la necesidad de crear un objeto de esa clase
  //Lo normal es que cuando una clase como esta es abstracta, es que tenga propiedades static
  //Cuál es la idea de las propiedades y métodos static? Que no son parte de los objetos, están como por encima de los objetos,
  //en el sentido de que, si yo creo objeto tipo alumno, guardo ese objeto, y el metodo se ejecuta sobre el propio objeto,
  //los static, da igual que objeto le ejecuta, la ejecución sería la misma
  static final String _host = "localhost"; //127.0.0.1, es nuesto servidor, si es otro servidor, es con la IP
  static final int _port = 3306; // Históricamente, MYSQL ocupa el puerto 3306, es el habitual
  static final String _user = "root";
  static final String _dbName = "miprimeraapiPOKEMON";

  //Final y cons para impedir que los valores de la variables cambien

  static Future<void> instalacion() async { //El método instalación, lo 1º que ejecuta mi app
    // El void significa que no devuelve nada
    //Cuando ponemos un método async le tenemos que dar el Future, porque nos lo dará en el futuro
    var settings = ConnectionSettings(host: _host, port: _port, user: _user);
    MySqlConnection conn = await MySqlConnection.connect(settings);
    await conn.query(
      "CREATE DATABASE IF NOT EXISTS $_dbName"
    ); //Query se utiliza para lanzar sentencias a la bbdd
    await conn.query("USE $_dbName");
    await crearTablaUsers(conn);
    await crearTablaPokemon(conn);
    await crearTablaUsuariosPokemon(conn);
    await conn.close();
  }

  static Future<MySqlConnection> obtenerConexion() async {
    var settings = ConnectionSettings( //lo siguiente es un constructor con argumentos nombrados
      host: _host, 
      port: _port, 
      user: _user,
      db: _dbName
    );
    MySqlConnection conn = await MySqlConnection.connect(settings);
    return conn; //La función crea la conexión y con el return me lo devuelve
  }

  static Future<void> crearTablaUsers(MySqlConnection conn) async {
    await conn.query("""CREATE TABLE IF NOT EXISTS users (
    iduser INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(20) NOT NULL,
    apellidos VARCHAR(50) NOT NULL,
    nick VARCHAR(10) NOT NULL,
    password VARCHAR(10) NOT NULL
    )""");
  }

  static Future<void> crearTablaPokemon(MySqlConnection conn) async {
    await conn.query("""CREATE TABLE IF NOT EXISTS pokemon (
    idpokemon INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
    nombre VARCHAR(50) NOT NULL,
    tipo1 VARCHAR(50) NOT NULL,
    tipo2 VARCHAR(50),
    ataque INT NOT NULL,
    defensa INT NOT NULL,
    hp INT NOT NULL,
    velocidad INT NOT NULL,
    ataqueesp INT NOT NULL,
    defensaesp INT NOT NULL
    )""");
  }

  static Future<void> crearTablaUsuariosPokemon(MySqlConnection conn) async {
    await conn.query("""CREATE TABLE IF NOT EXISTS usuariospokemon (
    idusuariospokemon INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
    idusuario INT,
    idpokemon INT,
    apodo VARCHAR(50)
    )""");
  }

  //OJO -> Es estático cuando podemos acceder a él sin necesidad de crear un objeto, se usa para métodos y propiedades
  //que no dependen de esos objetos
  //ASYNC-AWAIT -> Await es una palabra reservada que detiene la ejecución hasta que se completa el método que lleva detrás
  //Cuando en un método tengo que hacer alguna instrucción que se ejecuta FUERA de mi aplicación pierdo la sincronía
  //
}