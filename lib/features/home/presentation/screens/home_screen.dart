import 'package:safahat/core/localization/tr.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:safahat/core/resources/colors_and_styles.dart';
import 'package:safahat/features/favorites/presentation/bloc/favorites_cubit.dart';
import 'package:safahat/features/favorites/presentation/bloc/favorites_states.dart';
import 'package:safahat/features/favorites/presentation/bloc/favorites_store.dart';
import 'package:safahat/features/home/domain/entities/book.dart';
import 'package:safahat/features/home/presentation/bloc/home_cubit.dart';
import 'package:safahat/features/home/presentation/bloc/home_states.dart';
import 'package:safahat/features/home/presentation/widgets/book_card.dart';
import 'package:safahat/features/home/presentation/widgets/category_chips.dart';
import 'package:safahat/features/home/presentation/widgets/home_search_bar.dart';

import '../../../../core/routing/routing.dart';
import '../../../../core/widget/skeleton.dart';
import '../../../cart/presentation/widgets/cart_aware_user_header.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  void _toggleFavorite(Book book) => favoritesCubit.toggle(book);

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

        Widget booksContent;
        if (showLoading) {
          booksContent = const BookGridSkeleton();
        } else if (showError) {
          booksContent = _MessageBlock(
            message: state.booksMessage,
            actionLabel: tr.retry,
            onAction: cubit.loadBooks,
          );
        } else if (books.isEmpty) {
          booksContent = _MessageBlock(
            message: isSearching
                ? tr.noSearchResults
                : tr.noCategoryBooks,
          );
        } else {
          booksContent = GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            padding: EdgeInsets.fromLTRB(20.w, 20.h, 20.w, 24.h),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 16.h,
              crossAxisSpacing: 14.w,
              mainAxisExtent: 236.h,
            ),
            itemCount: books.length,
            itemBuilder: (context, index) {
              final book = books[index];
              return BlocBuilder<FavoritesCubit, FavoritesState>(
                bloc: favoritesCubit,
                builder: (context, _) => BookCard(
                  book: book,
                  isFavorite: favoritesCubit.isFavorite(book.id),
                  onFavoriteTap: () => _toggleFavorite(book),
                  onTap: () => Navigator.pushNamed(
                    context,
                    Routes.bookDetails,
                    arguments: book,
                  ),
                ),
              );
            },
          );
        }

        return Column(
          children: [
            CartAwareUserHeader(
              userName: state.user?.name ?? '',
              avatarUrl: state.user?.avatarUrl,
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
                      padding: EdgeInsets.only(top: 20.h),
                      child: HomeSearchBar(onChanged: cubit.search),
                    ),
                    Padding(
                      padding: EdgeInsets.only(top: 16.h),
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
      padding: EdgeInsets.symmetric(vertical: 40.h, horizontal: 20.w),
      child: Column(
        children: [
          Text(
            message,
            textAlign: TextAlign.center,
            style: smallTextStyle.copyWith(
              color: AppColors.of(context).textGrey,
            ),
          ),
          if (actionLabel != null) ...[
            SizedBox(height: 12.h),
            TextButton(onPressed: onAction, child: Text(actionLabel!)),
          ],
        ],
      ),
    );
  }
}