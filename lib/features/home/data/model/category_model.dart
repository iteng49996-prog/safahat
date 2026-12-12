import 'package:safahat/features/home/domain/entities/book_category.dart';

class CategoryModel extends BookCategory {
  const CategoryModel({required super.id, required super.name});

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      id: json['id'] as int,
      name: json['name'] as String,
    );
  }
}
