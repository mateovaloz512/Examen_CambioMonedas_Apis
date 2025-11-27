import 'package:flutter/material.dart';
import 'package:moneda_app/vistas/consulta_monedas.dart';
import 'vistas/login.dart';
import 'vistas/inicio.dart';
import 'vistas/monedas.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'App Monedas',
      theme: ThemeData(primarySwatch: Colors.blue),
      initialRoute: '/login',
      routes: {
        '/login': (context) => const Login(),
        '/inicio': (context) => const Inicio(),
        '/monedas': (context) => const MonedasPage(),
        '/consultaMoneda': (context) => const ConsultaMonedaVista(),
      },
    );
  }
}