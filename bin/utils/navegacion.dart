import 'dart:io';
import '../entities/entities.dart';
import 'sesion.dart';

abstract class Navegacion { //Una clase abstracta es una clase de la que no podemos crear objetos
//Por ejemplo, clase VEHÍCULOS, creamos coche, avión, moto, etc
//En la clase Navegación no podemos concretar nada, es como un concepto, algo más conceptual que físico
  static String inicio = "principal";

  static String principal() {
    String opcion;
    do {
      //Capturamos lo que el user escriba y nos aseguramos con do while que solo escoja una de las tres
      stdout.writeln("""Elige una opción:
    1. Iniciar sesión
    2. Registrarse
    3. Salir""");
      opcion = stdin.readLineSync() ?? "Error";
      if (opcion != "1" && opcion != "2" && opcion != "3") {
        stdout.writeln("Opción no válida");
      }
    } while (_opcionInvalida(opcion, 3));
    if (opcion == "1") {
      return "login";
    } else if (opcion == "2") {
      return "registro";
    } else {
      return "salir";
    }
  }

  static Future<String> registro() async {
    String nombre;
    String nick;
    String password;
    Map<String, String> datos = {};
    do {
      stdout.writeln("""Registro: Introduce tu nombre""");
      nombre = stdin.readLineSync() ?? "Error";
      stdout.writeln("Introduce tu usuario");
      nick = stdin.readLineSync() ?? "Error";
      stdout.writeln("Introduce tu contraseña");
      password = stdin.readLineSync() ?? "Error";
      if (nombre.isEmpty || nick.isEmpty || password.isEmpty) {
        //Compruebo que los campos no estén vacíos
        stdout.writeln("Ningún campo puede estar vacío");
      }
      if (password.length < 6) {
        //Compruebo que la contraseña no sea menor de 6 caracteres
        stdout.writeln("La contraseña no puede tener menos de 6 caracteres");
      }
    } while (nombre
            .isEmpty || //De estar algún campo vacío o password menor de 6 caracteres, le repito al user
        nick.isEmpty ||
        password.isEmpty ||
        password.length < 6);
    datos = {
      "nombre": nombre,
      "nick": nick,
      "password": password,
    }; //si está todo OK lo meto en un mapa con los datos introducidos
    bool registrado = await Usuario.registro(
      datos,
    ); //Si registrado es true es que se ha registrado y vuelve al menú principal para poder hacer el login
    if (registrado) {
      print("Te has registrado correctamente");
      return "principal"; //Cuando el user se registra va a la pantalla principal, para dar la opción de hacer login
    } else {
      //Aquí el menú sigue valiendo registro, por lo tanto el user sigue intentando haciendo el registro
      print("El usuario ya existe, vuelve a intentarlo");
      return "registro";
    }
  }

  static Future<String> login() async {
    String? nick;
    String? password;
    do {
      stdout.writeln("""Logueate:
    Introduce tu usuario""");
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
    bool logueado = await Sesion.login(nick, password);
    if (logueado) {
      print("Has iniciado sesión correctamente, ${Sesion.usuario!.nombre}");
      return "home";
    } else {
      print("Datos incorrectos, vuelve a intentarlo");
      return "login";
    }
  }

  static String home() {
    String? opcion;
    do {
      stdout.writeln("""Escoge una de estas opciones:
      1. Buscar Pokemon
      2. Adivina el Pokemon
      3. Compra aleatoria
      4. Mi equipo
      5. Salir""");
      opcion = stdin.readLineSync() ?? "Error";
      stdout.writeln("Introduce tu opción");
    } while (_opcionInvalida(opcion, 5));

    switch (opcion) {
      case "1":
        return "buscar";
      case "2":
        print("Esta opción aún no está disponible");
        return "home";
      case "3":
        print("Esta opción aún no está disponible");
        return "home";
      case "4":
        print("Esta opción aún no está disponible");
        return "home";
      default:
        return "principal";
    }
  }

  static bool _opcionInvalida(String opcion, int numero) { //IMPORTANTE CAE EN EXAMEN
  // ¿POR QUÉ ES PRIVADA? POR QUE SOLO LO LLAMO DESDE DENTRO DE MI CLASE (NAVEGACIÓN)
    return (int.tryParse(opcion) ?? 0) > numero || (int.tryParse(opcion) ?? 0) < 1;
  }
  }


