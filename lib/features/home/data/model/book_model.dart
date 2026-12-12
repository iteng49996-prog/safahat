import 'package:safahat/features/home/domain/entities/book.dart';

class BookModel extends Book {
  const BookModel({
    required super.id,
    required super.categoryId,
    required super.title,
    required super.author,
    required super.description,
    required super.price,
    required super.quantity,
    super.categoryName,
  });

  factory BookModel.fromJson(Map<String, dynamic> json) {
    final category = json['category'];
    return BookModel(
      id: json['id'] as int,
      categoryId: json['category_id'] as int,
      categoryName: category is Map ? category['name'] as String? : null,
      title: json['title'] as String,
      author: json['author'] as String? ?? '',
      description: json['description'] as String? ?? '',
      price: num.tryParse('${json['price']}') ?? 0,
      quantity: (num.tryParse('${json['quantity']}') ?? 0).toInt(),
    );
  }
}
