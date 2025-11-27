import 'package:flutter/material.dart';
import 'package:moneda_app/servicios/usuario_servicio.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final usuarioController = TextEditingController();
  final claveController = TextEditingController();

  final servicioUsuario = UsuarioServicio();

  Future<void> _login() async {
    final logueado = await servicioUsuario.login(
      usuarioController.text.trim(),
      claveController.text.trim(),
    );
    if (logueado && context.mounted) {
      Navigator.pushReplacementNamed(context, "/monedas");
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Usuario o clave no válidos")),
      );
    }
  }

  @override
  Widget build(BuildContext contexto) {
    return Scaffold(
      appBar: AppBar(title: const Text("Login Monedas")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: usuarioController,
              decoration: const InputDecoration(labelText: "Nombre de usuario:"),
            ),
            TextField(
              controller: claveController,
              decoration: const InputDecoration(labelText: "Clave:"),
              obscureText: true,
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _login,
              child: const Text("Iniciar sesión"),
            ),
          ],
        ),
      ),
    );
  }
}