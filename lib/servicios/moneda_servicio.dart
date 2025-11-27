import 'dart:convert';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;

class MonedaServicio {
  // ✅ Usa 10.0.2.2 para acceder al backend desde el emulador Android
  final String urlBase = "http://10.0.2.2:8080/api/monedas";
  final variablesApp = const FlutterSecureStorage();

  Future<String?> _getToken() async {
    return await variablesApp.read(key: "token");
  }

  Future<Map<String, String>> _getEncabezado() async {
    final token = await _getToken();
    return {
      "Content-Type": "application/json",
      if (token != null) "Authorization": "Bearer $token",
    };
  }

  /// Obtener lista de monedas
  Future<List<dynamic>> obtenerMonedas() async {
    final url = Uri.parse("$urlBase/listar");
    final encabezado = await _getEncabezado();
    final response = await http.get(url, headers: encabezado);

    print('Status code: ${response.statusCode}');
    print('Body: ${response.body}');

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    }
    throw Exception('Error al obtener monedas');
  }

  /// Obtener cambios de una moneda en un periodo
  Future<List<dynamic>> obtenerCambiosPorPeriodo(int monedaId, String desde, String hasta) async {
    final url = Uri.parse("$urlBase/listarporperiodo");
    final encabezado = await _getEncabezado();

    // ✅ Los nombres de las claves deben coincidir con PeriodoDto.java
    final body = jsonEncode({
      "idMoneda": monedaId, // corregido: la API espera "idMoneda"
      "desde": desde,
      "hasta": hasta,
    });

    final response = await http.post(url, headers: encabezado, body: body);

    print('Status code: ${response.statusCode}');
    print('Body: ${response.body}');

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    }
    throw Exception('Error al obtener cambios por periodo');
  }
}