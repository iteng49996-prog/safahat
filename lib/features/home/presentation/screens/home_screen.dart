import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:safahat/core/resources/colors_and_styles.dart';
import 'package:safahat/features/home/presentation/bloc/home_cubit.dart';
import 'package:safahat/features/home/presentation/bloc/home_states.dart';
import 'package:safahat/features/home/presentation/widgets/book_card.dart';
import 'package:safahat/features/home/presentation/widgets/category_chips.dart';
import 'package:safahat/features/home/presentation/widgets/home_header.dart';
import 'package:safahat/features/home/presentation/widgets/home_search_bar.dart';

import '../../../../core/routing/routing.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // TODO(backend): المفضلة لازم تجي من الباك اند وتتحدث عبر API.
  final Set<int> _favoriteIds = {};

  void _toggleFavorite(int bookId) {
    setState(() {
      if (!_favoriteIds.remove(bookId)) _favoriteIds.add(bookId);
    });
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<HomeCubit>();

    return BlocBuilder<HomeCubit, HomeState>(
      builder: (context, state) {
        final books = state.visibleBooks;
        final isSearching = state.searchQuery.trim().isNotEmpty;
        final noBooksYet = state.books.isEmpty;
        final showLoading = noBooksYet &&
            (state.booksState == StateValue.init ||
                state.booksState == StateValue.loading);
        final showError = noBooksYet && state.booksState == StateValue.error;

        // المحتوى اللي تحت التصنيفات حسب الحالة
        Widget booksContent;
        if (showLoading) {
          booksContent = const Padding(
            padding: EdgeInsets.symmetric(vertical: 60),
            child: Center(child: CircularProgressIndicator()),
          );
        } else if (showError) {
          booksContent = _MessageBlock(
            message: state.booksMessage,
            actionLabel: 'إعادة المحاولة',
            onAction: cubit.loadBooks,
          );
        } else if (books.isEmpty) {
          booksContent = _MessageBlock(
            message: isSearching
                ? 'لا توجد نتائج مطابقة للبحث'
                : 'لا توجد كتب في هذا التصنيف',
          );
        } else {
          booksContent = GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 16,
              crossAxisSpacing: 14,
              mainAxisExtent: 236,
            ),
            itemCount: books.length,
            itemBuilder: (context, index) {
              final book = books[index];
              return BookCard(
                book: book,
                isFavorite: _favoriteIds.contains(book.id),
                onFavoriteTap: () => _toggleFavorite(book.id),
                onTap: () => Navigator.pushNamed(
                  context,
                  Routes.bookDetails,
                  arguments: book,
                ),
              );
            },
          );
        }

        return Column(
          children: [
            // TODO: عداد السلة والإشعارات لما تجهز ميزاتهم.
            HomeHeader(
              userName: state.user?.name ?? '',
              onCartTap: () {},
              onNotificationsTap: () {},
            ),
            Expanded(
              child: RefreshIndicator(
                onRefresh: cubit.load,
                child: ListView(
                  padding: EdgeInsets.zero,
                  physics: const AlwaysScrollableScrollPhysics(),
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 20),
                      child: HomeSearchBar(onChanged: cubit.search),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(top: 16),
                      child: CategoryChips(
                        categories: state.categories,
                        selectedId: state.selectedCategoryId,
                        onSelected: cubit.selectCategory,
                      ),
                    ),
                    booksContent,
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

class _MessageBlock extends StatelessWidget {
  const _MessageBlock({
    required this.message,
    this.actionLabel,
    this.onAction,
  });

  final String message;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 20),
      child: Column(
        children: [
          Text(
            message,
            textAlign: TextAlign.center,
            style: smallTextStyle.copyWith(color: appTextGreyColor),
          ),
          if (actionLabel != null) ...[
            const SizedBox(height: 12),
            TextButton(onPressed: onAction, child: Text(actionLabel!)),
          ],
        ],
      ),
    );
  }
}