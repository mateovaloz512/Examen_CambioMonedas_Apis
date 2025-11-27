import 'package:flutter/material.dart';
import '../servicios/moneda_servicio.dart';

class ConsultaMonedaVista extends StatefulWidget {
  const ConsultaMonedaVista({super.key});

  @override
  State<ConsultaMonedaVista> createState() => _ConsultaMonedaVistaState();
}

class _ConsultaMonedaVistaState extends State<ConsultaMonedaVista> {
  late Map<String, dynamic> argumentos;
  List<dynamic> cambios = [];
  bool cargando = true;
  String? error;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    // Recibimos argumentos: monedaId, desde, hasta
    argumentos = ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;
    _cargarCambios();
  }

  Future<void> _cargarCambios() async {
    try {
      final servicio = MonedaServicio();
      final data = await servicio.obtenerCambiosPorPeriodo(
        argumentos["monedaId"],
        argumentos["desde"],
        argumentos["hasta"],
      );

      setState(() {
        cambios = data;
        cargando = false;
      });
    } catch (e) {
      setState(() {
        error = e.toString();
        cargando = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Consulta de Cambios")),
      body: cargando
          ? const Center(child: CircularProgressIndicator())
          : error != null
              ? Center(child: Text("Error: $error"))
              : cambios.isEmpty
                  ? const Center(child: Text("No hay cambios en este periodo"))
                  : _construirLista(),
    );
  }

  Widget _construirLista() {
    return ListView.builder(
      itemCount: cambios.length,
      itemBuilder: (context, index) {
        final c = cambios[index];

        return Card(
          child: ListTile(
            leading: CircleAvatar(child: Text("${index + 1}")),
            title: Text("Fecha: ${c['fecha']}"),
            subtitle: Text("Valor: ${c['valor']}"),
          ),
        );
      },
    );
  }
}