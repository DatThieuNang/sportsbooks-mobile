class Book {
  final String id;
  final String title;
  final String author;
  final double price;
  final double rating;
  final String cover; // Network hoặc asset path

  const Book({
    required this.id,
    required this.title,
    required this.author,
    required this.price,
    required this.rating,
    required this.cover,
  });
}
