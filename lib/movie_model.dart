class Movie {
  String id;
  String title;
  String year;
  String director;
  String genre;
  String synopsis;
  String imageUrl;

  Movie({
    required this.id,
    required this.title,
    required this.year,
    required this.director,
    required this.genre,
    required this.synopsis,
    required this.imageUrl,
  });

  // Convierte un documento de Firebase Firestore a un objeto Movie
  factory Movie.fromFirestore(Map<String, dynamic> data, String documentId) {
    return Movie(
      id: documentId,
      title: data['title'] ?? '',
      year: data['year'] ?? '',
      director: data['director'] ?? '',
      genre: data['genre'] ?? '',
      synopsis: data['synopsis'] ?? '',
      imageUrl: data['imageUrl'] ?? '',
    );
  }

  // Convierte un objeto Movie a un Map para guardarlo en Firebase
  Map<String, dynamic> toFirestoreMap() {
    return {
      'title': title,
      'year': year,
      'director': director,
      'genre': genre,
      'synopsis': synopsis,
      'imageUrl': imageUrl,
    };
  }
}