class Book {
  final int id;
  final int categoryId;
  final String? categoryName;
  final String title;
  final String author;
  final String description;

  final num price;
  final int quantity;

  final String? coverUrl;

  const Book({
    required this.id,
    required this.categoryId,
    this.categoryName,
    required this.title,
    required this.author,
    required this.description,
    required this.price,
    required this.quantity,
    this.coverUrl,
  });

  bool get isAvailable => quantity > 0;
}
