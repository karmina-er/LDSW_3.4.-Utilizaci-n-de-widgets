import 'package:flutter/material.dart';
<<<<<<< HEAD
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'movie_model.dart';

class DetailScreen extends StatefulWidget {
=======
import 'movie_model.dart';

class DetailScreen extends StatelessWidget {
>>>>>>> 42348e1926fd42eb1c854f1a6c300768b09146ae
  final Movie movie;
  const DetailScreen({super.key, required this.movie});

  @override
<<<<<<< HEAD
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  String _director = 'Cargando...';
  final String _apiKey = 'c4dc969c988d55f28141c6048f74010a';

  @override
  void initState() {
    super.initState();
    _obtenerDirectorAPI();
  }

  Future<void> _obtenerDirectorAPI() async {
    // Si ya trae un director válido (como las películas de Firebase), no hace la petición HTTP
    if (widget.movie.director != 'Ver en Detalles' &&
        widget.movie.director != 'Desconocido' &&
        widget.movie.director.isNotEmpty) {
      setState(() {
        _director = widget.movie.director;
      });
      return;
    }

    // Si viene de la API de TMDB, busca los créditos usando el ID de la película
    final String url = 'https://api.themoviedb.org/3/movie/${widget.movie.id}/credits?api_key=$_apiKey&language=es-MX';

    try {
      final response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final List crew = data['crew'] ?? [];

        final directorData = crew.firstWhere(
              (member) => member['job']?.toString().toLowerCase() == 'director',
          orElse: () => null,
        );

        setState(() {
          _director = directorData != null ? directorData['name'] : 'No disponible';
        });
      } else {
        setState(() {
          _director = 'Desconocido';
        });
      }
    } catch (e) {
      setState(() {
        _director = 'Desconocido';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    // AJUSTE DEL GÉNERO: Si viene vacío o dice "General", se cambia por un texto más limpio
    String textoGenero = (widget.movie.genre.isEmpty || widget.movie.genre == 'General')
        ? 'Película'
        : widget.movie.genre;

    return Scaffold(
      backgroundColor: const Color(0xFF121212),
=======
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      // AppBar transparente para que la imagen ocupe todo el espacio superior
>>>>>>> 42348e1926fd42eb1c854f1a6c300768b09146ae
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
<<<<<<< HEAD
        iconTheme: const IconThemeData(color: Colors.white),
=======
>>>>>>> 42348e1926fd42eb1c854f1a6c300768b09146ae
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
<<<<<<< HEAD
            Stack(
              children: [
                widget.movie.imageUrl.isNotEmpty
                    ? Image.network(widget.movie.imageUrl, width: double.infinity, height: 500, fit: BoxFit.cover)
                    : Container(height: 500, color: Colors.grey[900], child: const Icon(Icons.movie, size: 100, color: Colors.white)),
=======
            // Stack para poner el degradado sobre la imagen
            Stack(
              children: [
                movie.imageUrl.isNotEmpty
                    ? Image.network(movie.imageUrl, width: double.infinity, height: 500, fit: BoxFit.cover)
                    : Container(height: 500, color: Colors.grey[900], child: const Icon(Icons.movie, size: 100, color: Colors.white)),
                // Degradado para que la info de abajo se vea profesional
>>>>>>> 42348e1926fd42eb1c854f1a6c300768b09146ae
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
<<<<<<< HEAD
                  Text(widget.movie.title, style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.white)),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      _infoChip(widget.movie.year),
                      const SizedBox(width: 10),
                      // Aquí se despliega la variable con el género ya ajustado
                      _infoChip(textoGenero),
=======
                  Text(movie.title, style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.white)),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      _infoChip(movie.year),
                      const SizedBox(width: 10),
                      _infoChip(movie.genre),
>>>>>>> 42348e1926fd42eb1c854f1a6c300768b09146ae
                    ],
                  ),
                  const SizedBox(height: 20),
                  const Text('Sinopsis', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.redAccent)),
                  const SizedBox(height: 10),
<<<<<<< HEAD
                  Text(widget.movie.synopsis, style: const TextStyle(fontSize: 16, color: Colors.white70, height: 1.6, letterSpacing: 0.5)),
                  const SizedBox(height: 20),
                  Text('Director: $_director', style: const TextStyle(fontSize: 14, color: Colors.white54, fontStyle: FontStyle.italic)),
=======
                  Text(movie.synopsis, style: const TextStyle(fontSize: 16, color: Colors.white70, height: 1.6, letterSpacing: 0.5)),
                  const SizedBox(height: 20),
                  Text('Director: ${movie.director}', style: const TextStyle(fontSize: 14, color: Colors.white54, fontStyle: FontStyle.italic)),
>>>>>>> 42348e1926fd42eb1c854f1a6c300768b09146ae
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

<<<<<<< HEAD
=======
  // Widget auxiliar para etiquetas de estilo "etiqueta"
>>>>>>> 42348e1926fd42eb1c854f1a6c300768b09146ae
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