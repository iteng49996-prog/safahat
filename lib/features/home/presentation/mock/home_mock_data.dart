import '../../domain/entities/book.dart';
import '../../domain/entities/book_category.dart';

/// بيانات تجريبية مؤقتة لحد ما نربط مع الباك اند.
/// احذف هذا الملف لما يجهز الـ Cubit.
abstract class HomeMockData {
  // TODO(backend): GET /me -> name
  static const String userName = 'مريم الخطيب';

  // TODO(backend): عدد عناصر السلة
  static const int cartCount = 3;

  // TODO(backend): عدد/وجود إشعارات غير مقروءة
  static const bool hasUnreadNotifications = true;

  // TODO(backend): GET /categories
  static const List<BookCategory> categories = [
    BookCategory(id: 1, name: 'روايات'),
    BookCategory(id: 2, name: 'علوم'),
    BookCategory(id: 3, name: 'تاريخ'),
    BookCategory(id: 4, name: 'تطوير الذات'),
  ];

  // TODO(backend): GET /books  (و /books?category_id=)
  static const List<Book> books = [
    Book(
      id: 1,
      categoryId: 1,
      title: 'موسم الهجرة إلى الشمال',
      author: 'الطيب صالح',
      price: 18000,
      rating: 4.9,
      isAvailable: true,
    ),
    Book(
      id: 2,
      categoryId: 1,
      title: 'رجال في الشمس',
      author: 'غسان كنفاني',
      price: 15500,
      rating: 4.7,
      isAvailable: true,
    ),
    Book(
      id: 3,
      categoryId: 1,
      title: 'مئة عام من العزلة',
      author: 'غابرييل ماركيز',
      price: 22000,
      rating: 4.9,
      isAvailable: false,
    ),
    Book(
      id: 4,
      categoryId: 4,
      title: 'العادات الذرية',
      author: 'جيمس كلير',
      price: 24000,
      rating: 4.8,
      isAvailable: true,
    ),
    Book(
      id: 5,
      categoryId: 2,
      title: 'موجز تاريخ الزمن',
      author: 'ستيفن هوكينغ',
      price: 19000,
      rating: 4.6,
      isAvailable: true,
    ),
    Book(
      id: 6,
      categoryId: 3,
      title: 'العاقل',
      author: 'يوفال هراري',
      price: 27000,
      rating: 4.8,
      isAvailable: true,
    ),
  ];
}
