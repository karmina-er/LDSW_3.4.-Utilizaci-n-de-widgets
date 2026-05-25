import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'movie_model.dart';

class DetailScreen extends StatefulWidget {
  final Movie movie;
  const DetailScreen({super.key, required this.movie});

  @override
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
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Stack(
              children: [
                widget.movie.imageUrl.isNotEmpty
                    ? Image.network(widget.movie.imageUrl, width: double.infinity, height: 500, fit: BoxFit.cover)
                    : Container(height: 500, color: Colors.grey[900], child: const Icon(Icons.movie, size: 100, color: Colors.white)),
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
                  Text(widget.movie.title, style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.white)),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      _infoChip(widget.movie.year),
                      const SizedBox(width: 10),
                      // Aquí se despliega la variable con el género ya ajustado
                      _infoChip(textoGenero),
                    ],
                  ),
                  const SizedBox(height: 20),
                  const Text('Sinopsis', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.redAccent)),
                  const SizedBox(height: 10),
                  Text(widget.movie.synopsis, style: const TextStyle(fontSize: 16, color: Colors.white70, height: 1.6, letterSpacing: 0.5)),
                  const SizedBox(height: 20),
                  Text('Director: $_director', style: const TextStyle(fontSize: 14, color: Colors.white54, fontStyle: FontStyle.italic)),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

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