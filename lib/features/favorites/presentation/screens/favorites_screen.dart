import 'package:safahat/core/localization/tr.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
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


class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key, this.onBrowseTap});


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
              CartAwareUserHeader(userName: home.user?.name ?? '', avatarUrl: home.user?.avatarUrl),
              Padding(
                padding: EdgeInsets.fromLTRB(20.w, 20.h, 20.w, 0),
                child: _SearchField(onChanged: cubit.search),
              ),
              Expanded(
                child: BlocBuilder<FavoritesCubit, FavoritesState>(
                  builder: (context, state) {
                    // ما في كتب أصلاً -> الحالة الفاضية
                    if (state.books.isEmpty) {
                      return Padding(
                        padding: EdgeInsets.all(24.r),
                        child: FavoritesEmptyState(onBrowseTap: onBrowseTap),
                      );
                    }

                    final books = state.visibleBooks;
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: EdgeInsets.fromLTRB(20.w, 20.h, 20.w, 12.h),
                          child: Row(
                            children: [
                              Text(
                                tr.favorites,
                                style: smallTextStyle.copyWith(
                                  fontSize: 17.sp,
                                  fontWeight: FontWeight.w800,
                                  color: colors.textPrimary,
                                ),
                              ),
                              const Spacer(),
                              Text(
                                tr.booksCount(state.books.length),
                                style: smallTextStyle.copyWith(
                                  fontSize: 13.sp,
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
                              tr.noSearchResults,
                              style: smallTextStyle.copyWith(
                                color: colors.textGrey,
                              ),
                            ),
                          )
                              : GridView.builder(
                            padding: EdgeInsets.fromLTRB(20.w, 0, 20.w, 24.h),
                            gridDelegate:
                            SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              mainAxisSpacing: 16.h,
                              crossAxisSpacing: 14.w,
                              mainAxisExtent: 250.h,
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

/// حقل tr.searchFavorites
class _SearchField extends StatelessWidget {
  const _SearchField({required this.onChanged});

  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    return Container(
      height: 52.h,
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      decoration: BoxDecoration(
        color: colors.card,
        borderRadius: BorderRadius.circular(16.r),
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
          Icon(Icons.search_rounded, color: colors.textGrey, size: 22.r),
          SizedBox(width: 10.w),
          Expanded(
            child: TextField(
              onChanged: onChanged,
              textAlign: TextAlign.right,
              style: smallTextStyle.copyWith(
                fontSize: 14.sp,
                color: colors.textPrimary,
              ),
              decoration: InputDecoration(
                hintText: tr.searchFavorites,
                hintStyle: smallTextStyle.copyWith(
                  fontSize: 14.sp,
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