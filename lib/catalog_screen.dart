import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:cloud_firestore/cloud_firestore.dart';
<<<<<<< HEAD
import 'package:firebase_auth/firebase_auth.dart';
import 'movie_model.dart';
import 'detail_screen.dart';
import 'admin_screen.dart';
import 'home_screen.dart';
=======
import 'package:firebase_auth/firebase_auth.dart'; // ¡No olvides este import!
import 'movie_model.dart';
import 'detail_screen.dart';
import 'admin_screen.dart';
import 'home_screen.dart'; // Importa tu pantalla de inicio para el cierre de sesión
>>>>>>> 42348e1926fd42eb1c854f1a6c300768b09146ae

class CatalogScreen extends StatefulWidget {
  const CatalogScreen({super.key});

  @override
  State<CatalogScreen> createState() => _CatalogState();
}

class _CatalogState extends State<CatalogScreen> {
  List apiMovies = [];
  final String apiKey = 'c4dc969c988d55f28141c6048f74010a';

<<<<<<< HEAD
  // MAPA LOCAL PARA PASAR LOS GÉNEROS DE ID A TEXTO EN ESPAÑOL
  final Map<int, String> _genreMap = {
    28: 'Acción', 12: 'Aventura', 16: 'Animación', 35: 'Comedia',
    80: 'Crimen', 99: 'Documental', 18: 'Drama', 10751: 'Familia',
    14: 'Fantasía', 36: 'Historia', 27: 'Terror', 10402: 'Música',
    9648: 'Misterio', 10749: 'Romance', 878: 'Ciencia ficción',
    10770: 'Película de TV', 53: 'Suspense', 10752: 'Bélica', 37: 'Western'
  };

=======
>>>>>>> 42348e1926fd42eb1c854f1a6c300768b09146ae
  @override
  void initState() {
    super.initState();
    obtenerPeliculasAPI();
  }

  Future<void> obtenerPeliculasAPI() async {
    String url = 'https://api.themoviedb.org/3/movie/popular?api_key=$apiKey&language=es-MX&page=1';
    final response = await http.get(Uri.parse(url));
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      setState(() {
        apiMovies = data['results'];
      });
    }
  }

  // Función para cerrar sesión
  Future<void> _cerrarSesion() async {
    await FirebaseAuth.instance.signOut();
    if (mounted) {
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => const HomeScreen()),
            (route) => false,
      );
    }
  }

<<<<<<< HEAD
  // FUNCIÓN AUXILIAR PARA TRANSFORMAR LOS GENRE_IDS DE TMDB
  String _obtenerGeneroTxt(List<dynamic>? ids) {
    if (ids == null || ids.isEmpty) return 'General';
    List<String> encontrados = [];
    for (var id in ids) {
      if (_genreMap.containsKey(id)) {
        encontrados.add(_genreMap[id]!);
      }
    }
    return encontrados.isNotEmpty ? encontrados.take(2).join(' / ') : 'General';
  }

=======
>>>>>>> 42348e1926fd42eb1c854f1a6c300768b09146ae
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text('Cinemak', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.redAccent)),
        actions: [
          PopupMenuButton<String>(
            icon: const Icon(Icons.menu, color: Colors.white),
            onSelected: (value) {
              if (value == 'admin') {
                Navigator.push(context, MaterialPageRoute(builder: (context) => const AdminScreen()));
              } else if (value == 'logout') {
                _cerrarSesion();
              }
            },
            itemBuilder: (BuildContext context) => [
              const PopupMenuItem(value: 'admin', child: Text('Administración')),
              const PopupMenuItem(value: 'logout', child: Text('Cerrar Sesión', style: TextStyle(color: Colors.red))),
            ],
          )
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Text('Tendencias', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white)),
            ),
<<<<<<< HEAD
=======
            // ... (Tu ListView.builder de la API sigue igual)
>>>>>>> 42348e1926fd42eb1c854f1a6c300768b09146ae
            SizedBox(
              height: 250,
              child: apiMovies.isEmpty
                  ? const Center(child: CircularProgressIndicator(color: Colors.redAccent))
                  : ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: apiMovies.length,
                itemBuilder: (context, index) {
                  final item = apiMovies[index];
                  String poster = item['poster_path'] != null ? 'https://image.tmdb.org/t/p/w500${item['poster_path']}' : '';
<<<<<<< HEAD

=======
>>>>>>> 42348e1926fd42eb1c854f1a6c300768b09146ae
                  Movie movie = Movie(
                    id: item['id'].toString(),
                    title: item['title'] ?? '',
                    year: item['release_date']?.toString().split('-')[0] ?? 'N/A',
<<<<<<< HEAD
                    director: 'Ver en Detalles',
                    genre: _obtenerGeneroTxt(item['genre_ids']),
                    synopsis: item['overview'] ?? '',
                    imageUrl: poster,
                  );

                  return GestureDetector(
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => DetailScreen(movie: movie))),
                    child: Container(
                      width: 150,
                      margin: const EdgeInsets.symmetric(horizontal: 8),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(20),
                        child: Image.network(poster, fit: BoxFit.cover),
                      ),
                    ),
=======
                    director: 'Desconocido',
                    genre: 'General',
                    synopsis: item['overview'] ?? '',
                    imageUrl: poster,
                  );
                  return GestureDetector(
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => DetailScreen(movie: movie))),
                    child: Container(width: 150, margin: const EdgeInsets.symmetric(horizontal: 8), child: Image.network(poster, fit: BoxFit.cover)),
>>>>>>> 42348e1926fd42eb1c854f1a6c300768b09146ae
                  );
                },
              ),
            ),
            const Padding(
              padding: EdgeInsets.all(16.0),
              child: Text('Peliculas por la Comunidad', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white)),
            ),
            StreamBuilder<QuerySnapshot>(
              stream: FirebaseFirestore.instance.collection('movies').snapshots(),
              builder: (context, snapshot) {
                if (!snapshot.hasData) return const Center(child: CircularProgressIndicator(color: Colors.redAccent));
                final docs = snapshot.data!.docs;
                return GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, childAspectRatio: 0.65, crossAxisSpacing: 15, mainAxisSpacing: 15),
                  itemCount: docs.length,
                  itemBuilder: (context, index) {
                    final data = docs[index].data() as Map<String, dynamic>;
                    Movie customMovie = Movie.fromFirestore(data, docs[index].id);
                    return GestureDetector(
                      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => DetailScreen(movie: customMovie))),
                      child: Container(
                        decoration: BoxDecoration(borderRadius: BorderRadius.circular(20)),
                        child: ClipRRect(borderRadius: BorderRadius.circular(20), child: Image.network(customMovie.imageUrl, fit: BoxFit.cover)),
                      ),
                    );
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}