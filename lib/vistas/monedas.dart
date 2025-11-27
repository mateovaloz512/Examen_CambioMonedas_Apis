import 'package:flutter/material.dart';
import '../servicios/moneda_servicio.dart';

class MonedasPage extends StatefulWidget {
  const MonedasPage({super.key});

  @override
  State<MonedasPage> createState() => _MonedasPageState();
}

class _MonedasPageState extends State<MonedasPage> {
  final servicio = MonedaServicio();
  List<dynamic> monedas = [];
  bool loading = true;
  String? error;

  @override
  void initState() {
    super.initState();
    _cargarMonedas();
  }

  Future<void> _cargarMonedas() async {
    try {
      final data = await servicio.obtenerMonedas();
      setState(() {
        monedas = data;
        loading = false;
      });
    } catch (e) {
      setState(() {
        error = e.toString();
        loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Lista de Monedas")),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : error != null
              ? Center(child: Text("Error: $error"))
              : ListView.builder(
                  itemCount: monedas.length,
                  itemBuilder: (context, index) {
                    final moneda = monedas[index];
                    return ListTile(
                      title: Text(moneda["moneda"]), // nombre de la moneda
                      subtitle: Text("Emisor: ${moneda["emisor"]}"),
                      trailing: Text(moneda["sigla"]),
                      onTap: () {
                        // Navegamos a la pantalla de consulta de cambios
                        Navigator.pushNamed(
                          context,
                          '/consultaMoneda',
                          arguments: {
                            "monedaId": moneda["id"], // ID de la moneda
                            "desde": "2025-01-01",    // fechas de prueba
                            "hasta": "2025-01-31",
                          },
                        );
                      },
                    );
                  },
                ),
    );
  }
}