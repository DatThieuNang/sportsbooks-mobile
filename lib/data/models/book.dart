class Book {
  final String id;
  final String title;
  final String? titleVi;
  final String author;
  final String coverUrl;
  final String? description;
  final String category;
  final int priceVnd;

  const Book({
    required this.id,
    required this.title,
    this.titleVi,
    required this.author,
    required this.coverUrl,
    this.description,
    required this.category,
    required this.priceVnd,
  });

  String get priceVndLabel =>
      '${priceVnd.toString().replaceAllMapped(RegExp(r'(\d)(?=(\d{3})+(?!\d))'), (m) => '${m[1]}.')}₫';
}
