import 'package:flutter/material.dart';
import 'movie_model.dart';

class DetailScreen extends StatelessWidget {
  final Movie movie;
  const DetailScreen({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      // AppBar transparente para que la imagen ocupe todo el espacio superior
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Stack para poner el degradado sobre la imagen
            Stack(
              children: [
                movie.imageUrl.isNotEmpty
                    ? Image.network(movie.imageUrl, width: double.infinity, height: 500, fit: BoxFit.cover)
                    : Container(height: 500, color: Colors.grey[900], child: const Icon(Icons.movie, size: 100, color: Colors.white)),
                // Degradado para que la info de abajo se vea profesional
                Positioned(
                  bottom: 0, left: 0, right: 0, height: 150,
                  child: Container(
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Colors.black, Colors.transparent],
                        begin: Alignment.bottomCenter,
                        end: Alignment.topCenter,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(movie.title, style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.white)),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      _infoChip(movie.year),
                      const SizedBox(width: 10),
                      _infoChip(movie.genre),
                    ],
                  ),
                  const SizedBox(height: 20),
                  const Text('Sinopsis', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.redAccent)),
                  const SizedBox(height: 10),
                  Text(movie.synopsis, style: const TextStyle(fontSize: 16, color: Colors.white70, height: 1.6, letterSpacing: 0.5)),
                  const SizedBox(height: 20),
                  Text('Director: ${movie.director}', style: const TextStyle(fontSize: 14, color: Colors.white54, fontStyle: FontStyle.italic)),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  // Widget auxiliar para etiquetas de estilo "etiqueta"
  Widget _infoChip(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white10,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(text, style: const TextStyle(color: Colors.white70, fontSize: 12)),
    );
  }
}