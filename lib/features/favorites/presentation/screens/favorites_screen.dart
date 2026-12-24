import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:safahat/core/resources/colors_and_styles.dart';
import 'package:safahat/features/favorites/presentation/bloc/favorites_cubit.dart';
import 'package:safahat/features/favorites/presentation/bloc/favorites_states.dart';
import 'package:safahat/features/favorites/presentation/bloc/favorites_store.dart';
import 'package:safahat/features/favorites/presentation/widgets/favorite_book_card.dart';
import 'package:safahat/features/favorites/presentation/widgets/favorites_empty_state.dart';
import 'package:safahat/features/home/presentation/bloc/home_cubit.dart';
import 'package:safahat/features/home/presentation/bloc/home_states.dart';
import 'package:safahat/features/cart/presentation/widgets/cart_aware_user_header.dart';

/// تبويب "المفضلة" (نفس اسم الكلاس القديم حتى ما نعدّل main_layout)
class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key, this.onBrowseTap});

  /// زر "تصفح الكتب" بالحالة الفاضية (اختياري)
  final VoidCallback? onBrowseTap;

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: favoritesCubit,
      child: _FavoritesView(onBrowseTap: onBrowseTap),
    );
  }
}

class _FavoritesView extends StatelessWidget {
  const _FavoritesView({this.onBrowseTap});

  final VoidCallback? onBrowseTap;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final cubit = context.read<FavoritesCubit>();

    return BlocBuilder<HomeCubit, HomeState>(
      buildWhen: (p, c) => p.user != c.user,
      builder: (context, home) {
        return ColoredBox(
          color: colors.background,
          child: Column(
            children: [
              CartAwareUserHeader(userName: home.user?.name ?? ''),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
                child: _SearchField(onChanged: cubit.search),
              ),
              Expanded(
                child: BlocBuilder<FavoritesCubit, FavoritesState>(
                  builder: (context, state) {
                    // ما في كتب أصلاً -> الحالة الفاضية
                    if (state.books.isEmpty) {
                      return Padding(
                        padding: const EdgeInsets.all(24),
                        child: FavoritesEmptyState(onBrowseTap: onBrowseTap),
                      );
                    }

                    final books = state.visibleBooks;
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.fromLTRB(20, 20, 20, 12),
                          child: Row(
                            children: [
                              Text(
                                'المفضلة',
                                style: smallTextStyle.copyWith(
                                  fontSize: 17,
                                  fontWeight: FontWeight.w800,
                                  color: colors.textPrimary,
                                ),
                              ),
                              const Spacer(),
                              Text(
                                '${state.books.length} كتب',
                                style: smallTextStyle.copyWith(
                                  fontSize: 13,
                                  color: colors.textGrey,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Expanded(
                          child: books.isEmpty
                              ? Center(
                                  child: Text(
                                    'لا توجد نتائج مطابقة للبحث',
                                    style: smallTextStyle.copyWith(
                                      color: colors.textGrey,
                                    ),
                                  ),
                                )
                              : GridView.builder(
                                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
                                  gridDelegate:
                                      const SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: 2,
                                    mainAxisSpacing: 16,
                                    crossAxisSpacing: 14,
                                    mainAxisExtent: 250,
                                  ),
                                  itemCount: books.length,
                                  itemBuilder: (context, index) {
                                    final book = books[index];
                                    return FavoriteBookCard(
                                      book: book,
                                      onRemove: () => cubit.remove(book.id),
                                    );
                                  },
                                ),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

/// حقل "ابحث في المفضلة"
class _SearchField extends StatelessWidget {
  const _SearchField({required this.onChanged});

  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    return Container(
      height: 52,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: colors.card,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(
            color: Color(0x14000000),
            blurRadius: 10,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: [
          Icon(Icons.search_rounded, color: colors.textGrey, size: 22),
          const SizedBox(width: 10),
          Expanded(
            child: TextField(
              onChanged: onChanged,
              textAlign: TextAlign.right,
              style: smallTextStyle.copyWith(
                fontSize: 14,
                color: colors.textPrimary,
              ),
              decoration: InputDecoration(
                hintText: 'ابحث في المفضلة',
                hintStyle: smallTextStyle.copyWith(
                  fontSize: 14,
                  color: colors.textGrey,
                ),
                border: InputBorder.none,
                isDense: true,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
