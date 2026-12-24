import 'favorites_cubit.dart';

/// نسخة وحدة مشتركة لكل التطبيق (ما بتحتاج تسجيل بالـ DI).
/// أي شاشة تقدر تستدعي: favoritesCubit.toggle(book)
final favoritesCubit = FavoritesCubit();
