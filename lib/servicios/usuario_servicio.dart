import 'dart:convert';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;

class UsuarioServicio {
  // Para emulador Android usa 10.0.2.2, para web/dispositivo físico usa localhost o la IP de tu máquina
  final String urlBase = "http://10.0.2.2:8080/api/usuarios";
  final variablesApp = const FlutterSecureStorage();

  /// Login: valida usuario y clave contra la API
  Future<bool> login(String usuario, String clave) async {
    final url = Uri.parse("$urlBase/validar/$usuario/$clave");

    final response = await http.get(url);
    print('Status code: ${response.statusCode}');
    print('Body: ${response.body}');

    if (response.statusCode == 200) {
      // La API devuelve un JSON con { "usuario": {...}, "token": "..." }
      final data = jsonDecode(response.body);

      // Guardamos el token en almacenamiento seguro
      await variablesApp.write(key: "token", value: data["token"]);

      // Guardamos el objeto usuario como JSON string
      await variablesApp.write(
        key: "usuario",
        value: jsonEncode(data["usuario"]),
      );

      return true;
    }

    return false;
  }

  /// Recupera el token guardado
  Future<String?> getToken() async {
    return await variablesApp.read(key: "token");
  }

  /// Recupera el usuario guardado
  Future<Map<String, dynamic>?> getUsuario() async {
    final usuarioJson = await variablesApp.read(key: "usuario");
    if (usuarioJson != null) {
      return jsonDecode(usuarioJson);
    }
    return null;
  }

  /// Cierra sesión eliminando datos guardados
  Future<void> logout() async {
    await variablesApp.deleteAll();
  }
}