import 'package:flutter/material.dart';
import 'package:safahat/core/resources/colors_and_styles.dart';
import 'package:safahat/features/home/domain/entities/book.dart';
import 'package:safahat/features/home/presentation/widgets/add_to_order_button.dart';
import 'package:safahat/features/home/presentation/widgets/book_details_info.dart';
import 'package:safahat/features/home/presentation/widgets/book_details_top.dart';

class BookDetailsScreen extends StatefulWidget {
  const BookDetailsScreen({super.key, required this.book});

  final Book book;

  @override
  State<BookDetailsScreen> createState() => _BookDetailsScreenState();
}

class _BookDetailsScreenState extends State<BookDetailsScreen> {
  // TODO: المفضلة لازم تجي من الباك اند.
  bool _isFavorite = false;

  @override
  Widget build(BuildContext context) {
    final book = widget.book;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: AppColors.of(context).card,
        body: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    BookDetailsTop(
                      book: book,
                      isFavorite: _isFavorite,
                      onFavoriteTap: () {
                        setState(() => _isFavorite = !_isFavorite);
                      },
                      onBackTap: () => Navigator.pop(context),
                    ),
                    BookDetailsInfo(book: book),
                  ],
                ),
              ),
            ),
            AddToOrderButton(
              isAvailable: book.isAvailable,
              onTap: () {
                // TODO: حلااا هون ضيفي ميزة اضافة طلب وقت تعمليهااااااااا
              },
            ),
          ],
        ),
      ),
    );
  }
}