class Movie {
  final String id;
  final String title;
  final String description;
  final String imageUrl;
  final double rating;
  final int year;
  final List<String> genres;
  final String duration;
  final String category;

  Movie({
    required this.id,
    required this.title,
    required this.description,
    required this.imageUrl,
    required this.rating,
    required this.year,
    required this.genres,
    required this.duration,
    required this.category,
  });
}