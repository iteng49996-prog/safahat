import 'package:flutter/material.dart';
import 'package:safahat/core/resources/colors_and_styles.dart';
import 'package:safahat/features/home/domain/entities/book.dart';
import 'package:safahat/features/home/presentation/mock/home_mock_data.dart';
import 'package:safahat/features/home/presentation/widgets/book_card.dart';
import 'package:safahat/features/home/presentation/widgets/category_chips.dart';
import 'package:safahat/features/home/presentation/widgets/home_header.dart';
import 'package:safahat/features/home/presentation/widgets/home_search_bar.dart';
import 'package:safahat/features/home/presentation/widgets/section_header.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int? _selectedCategoryId;

  // TODO(backend): المفضلة لازم تجي من الباك اند وتتحدث عبر API.
  final Set<int> _favoriteIds = {};

  // TODO(backend): استبدل بقراءة الكتب من الـ Cubit (GET /books?category_id=).
  List<Book> get _visibleBooks {
    final id = _selectedCategoryId;
    if (id == null) return HomeMockData.books;
    return HomeMockData.books.where((b) => b.categoryId == id).toList();
  }

  void _toggleFavorite(int bookId) {
    setState(() {
      if (!_favoriteIds.remove(bookId)) _favoriteIds.add(bookId);
    });
  }

  @override
  Widget build(BuildContext context) {
    final books = _visibleBooks;

    return Column(
      children: [
        // TODO(backend): الاسم من GET /me، والعدادات من السلة والإشعارات.
        HomeHeader(
          userName: HomeMockData.userName,
          cartCount: HomeMockData.cartCount,
          hasUnreadNotifications: HomeMockData.hasUnreadNotifications,
          onCartTap: () {},
          onNotificationsTap: () {},
        ),
        Expanded(
          child: CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.only(top: 20),
                  // TODO(backend): البحث باسم الكتاب أو المؤلف.
                  child: HomeSearchBar(
                    onChanged: (query) {},
                    onFilterTap: () {},
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.only(top: 16),
                  // TODO(backend): التصنيفات من GET /categories.
                  child: CategoryChips(
                    categories: HomeMockData.categories,
                    selectedId: _selectedCategoryId,
                    onSelected: (id) =>
                        setState(() => _selectedCategoryId = id),
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.only(top: 20, bottom: 12),
                  child: SectionHeader(
                    title: 'كتب المكتبة',
                    actionLabel: 'عرض الكل',
                    onActionTap: () {},
                  ),
                ),
              ),
              if (books.isEmpty)
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 40),
                    child: Center(
                      child: Text(
                        'لا توجد كتب في هذا التصنيف',
                        style: smallTextStyle.copyWith(
                          color: appTextGreyColor,
                        ),
                      ),
                    ),
                  ),
                )
              else
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
                  sliver: SliverGrid(
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisSpacing: 16,
                      crossAxisSpacing: 14,
                      mainAxisExtent: 262,
                    ),
                    delegate: SliverChildBuilderDelegate(
                      (context, index) {
                        final book = books[index];
                        return BookCard(
                          book: book,
                          isFavorite: _favoriteIds.contains(book.id),
                          onFavoriteTap: () => _toggleFavorite(book.id),
                          onTap: () {}, // TODO: شاشة تفاصيل الكتاب
                        );
                      },
                      childCount: books.length,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}
