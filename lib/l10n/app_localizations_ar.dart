// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get statusPreparing => 'قيد التحضير';

  @override
  String get statusShipped => 'تم الإرسال';

  @override
  String get statusReceived => 'مستلمة';

  @override
  String get paymentUnpaid => 'غير مدفوع';

  @override
  String get paymentPaid => 'مدفوع';

  @override
  String get authRegistered => 'تم إنشاء الحساب بنجاح.';

  @override
  String get authInvalidCredentials => 'رقم الموبايل أو كلمة المرور غير صحيحة.';

  @override
  String get authLoggedIn => 'تم تسجيل الدخول بنجاح.';

  @override
  String get authLoggedOut => 'تم تسجيل الخروج بنجاح.';

  @override
  String get authorizationDenied => 'غير مصرح لك بتنفيذ هذا الإجراء.';

  @override
  String get errorUnauthenticated => 'يجب تسجيل الدخول أولاً.';

  @override
  String get errorNotFound => 'العنصر المطلوب غير موجود.';

  @override
  String get favoritesAdded => 'تمت إضافة الكتاب إلى المفضلة بنجاح.';

  @override
  String get favoritesRemoved => 'تمت إزالة الكتاب من المفضلة بنجاح.';

  @override
  String get notificationsMarkedRead => 'تم تحديد الإشعار كمقروء.';

  @override
  String get ordersOverdueBooks =>
      'لديك كتب تجاوزت موعد الإرجاع. يُرجى إعادتها قبل إنشاء طلب جديد.';

  @override
  String ordersAvailableCopies(int available, String book) {
    return 'لا يتوفر سوى $available نسخة من كتاب «$book».';
  }

  @override
  String get ordersNotYourOrder => 'هذا الطلب ليس تابعاً لك.';

  @override
  String get ordersReceiveOnly => 'يمكنك فقط تحديد الطلب على أنه مستلَم.';

  @override
  String ordersInvalidStatusTransition(String from, String to) {
    return 'لا يمكن تغيير حالة الطلب من $from إلى $to.';
  }

  @override
  String ordersNotEnoughCopies(String book) {
    return 'لا توجد نسخ كافية من كتاب «$book».';
  }

  @override
  String get ordersNewRequestTitle => 'طلب استعارة جديد';

  @override
  String ordersNewRequestBody(String name, int orderId) {
    return 'قدّم $name طلب استعارة جديداً برقم $orderId.';
  }

  @override
  String get remindersDueSoonTitle => 'تذكير بموعد إعادة الكتاب';

  @override
  String remindersDueSoonBody(String book) {
    return 'تبقّى يومان على موعد إعادة كتاب «$book».';
  }

  @override
  String get remindersDueTodayTitle => 'موعد إعادة الكتاب اليوم';

  @override
  String remindersDueTodayBody(String book) {
    return 'اليوم هو موعد إعادة كتاب «$book». يُرجى إعادته في الوقت المحدد.';
  }

  @override
  String validationRequired(String field) {
    return 'حقل $field مطلوب.';
  }

  @override
  String validationMinLength(String field, int min) {
    return 'يجب ألا يقل طول $field عن $min أحرف.';
  }

  @override
  String validationConfirmed(String field) {
    return 'تأكيد $field غير متطابق.';
  }

  @override
  String validationNumber(String field) {
    return 'يجب أن يكون $field رقماً.';
  }

  @override
  String validationMinValue(String field, int min) {
    return 'يجب ألا تقل قيمة $field عن $min.';
  }

  @override
  String validationDateAfterToday(String field) {
    return 'يجب أن يكون $field تاريخاً بعد اليوم.';
  }

  @override
  String get validationNoBooks => 'أضف كتاباً واحداً على الأقل إلى الطلب.';

  @override
  String get fieldName => 'الاسم';

  @override
  String get fieldPhone => 'رقم الموبايل';

  @override
  String get fieldPassword => 'كلمة المرور';

  @override
  String get fieldPasswordConfirmation => 'تأكيد كلمة المرور';

  @override
  String get fieldCategory => 'التصنيف';

  @override
  String get fieldTitle => 'عنوان الكتاب';

  @override
  String get fieldAuthor => 'المؤلف';

  @override
  String get fieldDescription => 'الوصف';

  @override
  String get fieldPrice => 'السعر';

  @override
  String get fieldQuantity => 'الكمية';

  @override
  String get fieldReturnDate => 'موعد الإرجاع';

  @override
  String get appName => 'صفحات';

  @override
  String get welcome => 'أهلاً،';

  @override
  String get login => 'تسجيل الدخول';

  @override
  String get loginSubtitle => 'مرحباً بعودتك إلى مكتبتك';

  @override
  String get noAccount => 'ليس لديك حساب؟';

  @override
  String get signUpNow => 'سجل الآن';

  @override
  String get phoneLabel => 'رقم الموبايل';

  @override
  String get passwordLabel => 'كلمة المرور';

  @override
  String get forgotPassword => 'نسيت كلمة المرور؟';

  @override
  String enterCode(Object length) {
    return 'أدخل الرمز المكوّن من $length أرقام';
  }

  @override
  String get codeSent => 'تم إرسال رمز جديد';

  @override
  String get verifyTitle => 'تأكيد الحساب';

  @override
  String codeSentTo(Object phone) {
    return 'أدخل الرمز المرسل إلى $phone';
  }

  @override
  String get confirm => 'تأكيد';

  @override
  String resendAfter(Object seconds) {
    return 'إعادة الإرسال بعد $seconds ثانية';
  }

  @override
  String get resendCode => 'إعادة إرسال الرمز';

  @override
  String verificationCode(Object code) {
    return 'كود التحقق: $code';
  }

  @override
  String get enterFullName => 'الرجاء إدخال الاسم الكامل';

  @override
  String get pleaseConfirmPassword => 'يرجى تأكيد كلمة المرور';

  @override
  String get passwordsMismatch => 'كلمتا المرور غير متطابقتين';

  @override
  String get createAccount => 'إنشاء حساب';

  @override
  String get registerSubtitle => 'أنشئ حسابك وابدأ رحلتك مع الكتب';

  @override
  String get haveAccount => 'لديك حساب؟';

  @override
  String get fullName => 'الاسم الكامل';

  @override
  String get nameHint => 'أدخل اسمك هنا';

  @override
  String get confirmPasswordLabel => 'تأكيد كلمة المرور';

  @override
  String get passwordRequired => 'كلمة السر مطلوبة';

  @override
  String get passwordShort => 'كلمة المرور قصيرة';

  @override
  String get phoneRequired => 'يرجى إدخال رقم هاتفك';

  @override
  String get phoneInvalid => 'يرجى إدخال رقم هاتف صحيح (مثال: 0999999999)';

  @override
  String get bookUnavailableNow => 'هذا الكتاب غير متوفر حالياً';

  @override
  String get alreadyInOrder => 'الكتاب موجود بالطلبية مسبقاً';

  @override
  String get addedToOrder => 'تمت إضافة الكتاب إلى الطلبية';

  @override
  String get pickDates => 'حدّد موعد الإرجاع لكل كتاب';

  @override
  String get cashOnDelivery => 'الدفع عند الاستلام';

  @override
  String get orderSent => 'تم إرسال طلبك بنجاح';

  @override
  String get awaitingApproval => 'بانتظار موافقة المكتبة';

  @override
  String get orderNumber => 'رقم الطلب';

  @override
  String get viewMyOrders => 'عرض طلباتي';

  @override
  String get backHome => 'العودة إلى الرئيسية';

  @override
  String get address => 'العنوان';

  @override
  String get addressHint => 'دمشق، المزة، شارع الجلاء';

  @override
  String get paymentInfo => 'معلومات الدفع';

  @override
  String get cashOrCard => 'نقداً أو عن طريق بطاقة الدفع';

  @override
  String get notes => 'ملاحظات';

  @override
  String get notesHint => 'أضف أي ملاحظة للمكتبة (اختياري)';

  @override
  String booksNumber(Object count) {
    return 'عدد الكتب $count';
  }

  @override
  String total(Object amount) {
    return 'الإجمالي $amount';
  }

  @override
  String get sendOrder => 'إرسال الطلب';

  @override
  String get returnDate => 'موعد الإرجاع';

  @override
  String get chooseReturnDate => 'اختر موعد الإرجاع';

  @override
  String get myCart => 'طلبيتي';

  @override
  String booksCount(Object count) {
    return '$count كتب';
  }

  @override
  String get emptyCart => 'طلبيتك فارغة';

  @override
  String get emptyCartHint => 'أضف كتباً إلى طلبيتك لتبدأ رحلة قراءة جديدة';

  @override
  String get browseBooks => 'تصفح الكتب';

  @override
  String get favorites => 'المفضلة';

  @override
  String get noSearchResults => 'لا توجد نتائج مطابقة للبحث';

  @override
  String get searchFavorites => 'ابحث في المفضلة';

  @override
  String get available => 'متوفر';

  @override
  String get unavailable => 'غير متوفر';

  @override
  String get noFavorites => 'لم تضف أي كتاب للمفضلة بعد';

  @override
  String get favoritesHint => 'اضغط على رمز القلب لحفظ الكتب التي تحبها';

  @override
  String get retry => 'إعادة المحاولة';

  @override
  String get noCategoryBooks => 'لا توجد كتب في هذا التصنيف';

  @override
  String get currency => 'ل.س';

  @override
  String get addToOrder => 'إضافة إلى الطلبية';

  @override
  String get currentlyUnavailable => 'غير متوفر حالياً';

  @override
  String get noDescription => 'لا يوجد وصف لهذا الكتاب';

  @override
  String get showLess => 'عرض أقل';

  @override
  String get readMore => 'قراءة المزيد';

  @override
  String get bookDescription => 'وصف الكتاب';

  @override
  String availableQuantity(Object quantity) {
    return 'الكمية المتوفرة: $quantity';
  }

  @override
  String get all => 'الكل';

  @override
  String get searchBooks => 'ابحث باسم الكتاب أو المؤلف أو التصنيف';

  @override
  String get home => 'الرئيسية';

  @override
  String get myOrders => 'طلباتي';

  @override
  String get account => 'حسابي';

  @override
  String get borrower => 'المستعير';

  @override
  String get orderDate => 'تاريخ الطلب';

  @override
  String booksTitle(Object count) {
    return 'الكتب ($count)';
  }

  @override
  String returnDateValue(Object date) {
    return 'موعد الإرجاع $date';
  }

  @override
  String get deliveryLocation => 'موقع التوصيل';

  @override
  String get locationSet => 'تم تحديد الموقع على الخريطة';

  @override
  String get locationNotSet => 'لم يتم تحديد موقع التوصيل';

  @override
  String get payment => 'الدفع';

  @override
  String get markPaid => 'تحديد كمدفوع';

  @override
  String get markUnpaid => 'تحديد كغير مدفوع';

  @override
  String get orderDelivered => 'تم تسليم الطلب';

  @override
  String updateStatusTo(Object status) {
    return 'تحديث الحالة إلى: $status';
  }

  @override
  String get confirmReceipt => 'تأكيد الاستلام';

  @override
  String get awaitingShipment => 'بانتظار إرسال الطلب';

  @override
  String get orderReceived => 'تم استلام الطلب';

  @override
  String get archiveEmpty => 'الأرشيف فاضي حالياً';

  @override
  String get noCurrentOrders => 'لا توجد طلبات حالية';

  @override
  String get overdue => 'متأخر عن موعد الإرجاع';

  @override
  String get dueToday => 'موعد الإرجاع اليوم';

  @override
  String get oneDayLeft => 'تبقى يوم واحد للإرجاع';

  @override
  String get twoDaysLeft => 'تبقى يومان للإرجاع';

  @override
  String daysLeft(Object days) {
    return 'تبقى $days أيام للإرجاع';
  }

  @override
  String receivedOn(Object date) {
    return 'استلام $date';
  }

  @override
  String returnedOn(Object date) {
    return 'إرجاع $date';
  }

  @override
  String get returned => 'تم الإرجاع';

  @override
  String orderTitle(Object number) {
    return 'طلب رقم $number';
  }

  @override
  String orderSummary(Object date, Object count) {
    return '$date · $count كتب';
  }

  @override
  String get orderPrepared => 'تم تجهيز طلبك';

  @override
  String get orderOnWay => 'الطلب في طريقه إليك';

  @override
  String get awaitingConfirm => 'بانتظار تأكيد الاستلام';

  @override
  String get searchOrders => 'ابحث باسم الكتاب أو المؤلف';

  @override
  String get currentOrders => 'الطلبات الحالية';

  @override
  String get archive => 'الأرشيف';

  @override
  String get logout => 'تسجيل الخروج';

  @override
  String get logoutQuestion => 'هل تريد تسجيل الخروج؟';

  @override
  String get cancel => 'إلغاء';

  @override
  String get exit => 'خروج';

  @override
  String get appearance => 'المظهر';

  @override
  String get language => 'اللغة';

  @override
  String get faq => 'الأسئلة الشائعة';

  @override
  String get editName => 'تعديل الاسم';

  @override
  String get save => 'حفظ';

  @override
  String get pickFromGallery => 'اختيار صورة من المعرض';

  @override
  String get deletePhoto => 'حذف الصورة';

  @override
  String get editProfile => 'تعديل الملف الشخصي';

  @override
  String get light => 'فاتح';

  @override
  String get dark => 'داكن';

  @override
  String get system => 'حسب النظام';

  @override
  String get slogan => 'استعر كتابك بسهولة';

  @override
  String get month1 => 'كانون الثاني';

  @override
  String get month2 => 'شباط';

  @override
  String get month3 => 'آذار';

  @override
  String get month4 => 'نيسان';

  @override
  String get month5 => 'أيار';

  @override
  String get month6 => 'حزيران';

  @override
  String get month7 => 'تموز';

  @override
  String get month8 => 'آب';

  @override
  String get month9 => 'أيلول';

  @override
  String get month10 => 'تشرين الأول';

  @override
  String get month11 => 'تشرين الثاني';

  @override
  String get month12 => 'كانون الأول';

  @override
  String get faqQ1 => 'كيف أستعير كتاباً؟';

  @override
  String get faqA1 =>
      'افتح صفحة الكتاب واضغط «إضافة إلى الطلبية»، ثم من طلبيتك حدّد موعد الإرجاع لكل كتاب وأرسل الطلب.';

  @override
  String get faqQ2 => 'كيف أتابع طلبي؟';

  @override
  String get faqA2 =>
      'من تاب «طلباتي». يمر الطلب بثلاث حالات: قيد التحضير، ثم تم الإرسال، ثم مستلمة.';

  @override
  String get faqQ3 => 'ماذا أفعل عند وصول الكتب؟';

  @override
  String get faqA3 => 'افتح تفاصيل الطلب واضغط «تأكيد الاستلام».';

  @override
  String get faqQ4 => 'كيف أدفع؟';

  @override
  String get faqA4 => 'الدفع عند الاستلام.';

  @override
  String get faqQ5 => 'ماذا يحدث إذا تأخرت في إرجاع كتاب؟';

  @override
  String get faqA5 => 'لا يمكنك إنشاء طلب جديد قبل إعادة الكتب المتأخرة.';

  @override
  String get faqQ6 => 'كيف أحفظ كتاباً في المفضلة؟';

  @override
  String get faqA6 => 'اضغط على رمز القلب، وستجده في تاب «المفضلة».';

  @override
  String get faqQ7 => 'كيف أعدّل اسمي أو صورتي؟';

  @override
  String get faqA7 =>
      'من تاب «حسابي»: زر «تعديل الملف الشخصي» للاسم، وأيقونة الكاميرا للصورة.';

  @override
  String get categoryNovels => 'روايات';

  @override
  String get categoryScience => 'علوم';

  @override
  String get categoryHistory => 'تاريخ';

  @override
  String get categorySelfHelp => 'تطوير الذات';

  @override
  String get categoryProgramming => 'برمجة';
}
