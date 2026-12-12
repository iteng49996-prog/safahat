class Book {
  final int id;
  final int categoryId;
  final String title;
  final String author;

  /// السعر كما يرجع من الباك اند (التنسيق والعملة بطبقة العرض).
  final num price;
  final double rating;
  final bool isAvailable;

  /// رابط صورة الغلاف من الباك اند. إذا null بيتولد غلاف بتدرج لوني.
  final String? coverUrl;

  const Book({
    required this.id,
    required this.categoryId,
    required this.title,
    required this.author,
    required this.price,
    required this.rating,
    required this.isAvailable,
    this.coverUrl,
  });
}
