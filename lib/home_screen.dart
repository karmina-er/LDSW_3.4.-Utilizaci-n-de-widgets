import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'catalog_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // Lógica de Ingreso mejorada
  Future<void> _login() async {
    try {
      await _auth.signInWithEmailAndPassword(
        email: _emailController.text.trim(),
        password: _passwordController.text.trim(),
      );
      _navigateToCatalog();
    } on FirebaseAuthException catch (e) {
      _showError("Error: ${e.code}");
    } catch (e) {
      _showError(e.toString());
    }
  }

  // Lógica de Registro mejorada
  Future<void> _register() async {
    // Validación básica antes de enviar a Firebase
    if (_emailController.text.isEmpty || _passwordController.text.length < 6) {
      _showError("El correo es requerido y la contraseña debe tener al menos 6 caracteres");
      return;
    }

    try {
      await _auth.createUserWithEmailAndPassword(
        email: _emailController.text.trim(),
        password: _passwordController.text.trim(),
      );
      _navigateToCatalog();
    } on FirebaseAuthException catch (e) {
      _showError("Error: ${e.code}");
    } catch (e) {
      _showError("Error: ${e.toString()}");
    }
  }

  void _navigateToCatalog() {
    Navigator.pushReplacement(
      context,
<<<<<<< HEAD
      MaterialPageRoute(builder: (context) => CatalogScreen()),
=======
      MaterialPageRoute(builder: (context) => const CatalogScreen()),
>>>>>>> 42348e1926fd42eb1c854f1a6c300768b09146ae
    );
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), backgroundColor: Colors.redAccent),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          SizedBox.expand(
            child: Image.asset('assets/fondo.png', fit: BoxFit.cover),
          ),
          Container(color: Colors.black.withOpacity(0.6)),
          Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.4),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.movie, size: 80, color: Colors.redAccent),
                    const SizedBox(height: 10),
                    const Text('Bienvenido', style: TextStyle(fontSize: 30, color: Colors.white, fontWeight: FontWeight.bold)),
                    const Text('Cinemak', style: TextStyle(fontSize: 24, color: Colors.redAccent)),
                    const SizedBox(height: 25),
                    TextField(
                      controller: _emailController,
                      decoration: const InputDecoration(labelText: 'Correo', labelStyle: TextStyle(color: Colors.white)),
                    ),
                    TextField(
                      controller: _passwordController,
                      obscureText: true,
                      decoration: const InputDecoration(labelText: 'Contraseña', labelStyle: TextStyle(color: Colors.white)),
                    ),
                    const SizedBox(height: 30),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(backgroundColor: Colors.redAccent, minimumSize: const Size(200, 45)),
                      onPressed: _login,
                      child: const Text('Ingresar', style: TextStyle(color: Colors.white, fontSize: 16)),
                    ),
                    const SizedBox(height: 10),
                    TextButton(
                      onPressed: _register,
                      child: const Text('Registrarse como nuevo usuario', style: TextStyle(color: Colors.white70)),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}