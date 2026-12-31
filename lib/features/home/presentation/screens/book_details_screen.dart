import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:safahat/core/di/injection.dart';
import 'package:safahat/core/routing/routing.dart';
import 'package:safahat/features/cart/presentation/bloc/cart_cubit.dart';
import 'package:safahat/features/favorites/presentation/bloc/favorites_cubit.dart';
import 'package:safahat/features/favorites/presentation/bloc/favorites_states.dart';
import 'package:safahat/features/favorites/presentation/bloc/favorites_store.dart';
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
  void _addToOrder() {
    final message = sl<CartCubit>().addBook(widget.book);
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
    Navigator.pushNamed(context, Routes.cart);
  }

  @override
  Widget build(BuildContext context) {
    final book = widget.book;

    return Directionality(
      textDirection: Directionality.of(context),
      child: Scaffold(
        backgroundColor: AppColors.of(context).card,
        body: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    BlocBuilder<FavoritesCubit, FavoritesState>(
                      bloc: favoritesCubit,
                      builder: (context, _) => BookDetailsTop(
                        book: book,
                        isFavorite: favoritesCubit.isFavorite(book.id),
                        onFavoriteTap: () => favoritesCubit.toggle(book),
                        onBackTap: () => Navigator.pop(context),
                      ),
                    ),
                    BookDetailsInfo(book: book),
                  ],
                ),
              ),
            ),
            AddToOrderButton(
              isAvailable: book.isAvailable,
              onTap: _addToOrder,
            ),
          ],
        ),
      ),
    );
  }
}