// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get statusPreparing => 'Preparing';

  @override
  String get statusShipped => 'Shipped';

  @override
  String get statusReceived => 'Received';

  @override
  String get paymentUnpaid => 'Unpaid';

  @override
  String get paymentPaid => 'Paid';

  @override
  String get authRegistered => 'Registered successfully.';

  @override
  String get authInvalidCredentials => 'Invalid phone number or password.';

  @override
  String get authLoggedIn => 'Logged in successfully.';

  @override
  String get authLoggedOut => 'Logged out successfully.';

  @override
  String get authorizationDenied =>
      'You are not authorized to perform this action.';

  @override
  String get errorUnauthenticated => 'You are not logged in.';

  @override
  String get errorNotFound => 'The requested item was not found.';

  @override
  String get favoritesAdded => 'Book added to favorites successfully.';

  @override
  String get favoritesRemoved => 'Book removed from favorites successfully.';

  @override
  String get notificationsMarkedRead => 'Notification marked as read.';

  @override
  String get ordersOverdueBooks =>
      'You have overdue books. Please return them before placing a new order.';

  @override
  String ordersAvailableCopies(int available, String book) {
    return 'Only $available copies of \"$book\" are available.';
  }

  @override
  String get ordersNotYourOrder => 'This is not your order.';

  @override
  String get ordersReceiveOnly => 'You can only mark an order as received.';

  @override
  String ordersInvalidStatusTransition(String from, String to) {
    return 'Cannot change status from $from to $to.';
  }

  @override
  String ordersNotEnoughCopies(String book) {
    return 'Not enough copies of \"$book\".';
  }

  @override
  String get ordersNewRequestTitle => 'New Borrow Request';

  @override
  String ordersNewRequestBody(String name, int orderId) {
    return '$name placed a new borrow request #$orderId.';
  }

  @override
  String get remindersDueSoonTitle => 'Book Return Reminder';

  @override
  String remindersDueSoonBody(String book) {
    return 'You have 2 days left to return \"$book\".';
  }

  @override
  String get remindersDueTodayTitle => 'Book Return Due Today';

  @override
  String remindersDueTodayBody(String book) {
    return 'Today is the return date for \"$book\". Please return it on time.';
  }

  @override
  String validationRequired(String field) {
    return 'The $field is required.';
  }

  @override
  String validationMinLength(String field, int min) {
    return 'The $field must be at least $min characters.';
  }

  @override
  String validationConfirmed(String field) {
    return 'The $field confirmation does not match.';
  }

  @override
  String validationNumber(String field) {
    return 'The $field must be a number.';
  }

  @override
  String validationMinValue(String field, int min) {
    return 'The $field must be at least $min.';
  }

  @override
  String validationDateAfterToday(String field) {
    return 'The $field must be a date after today.';
  }

  @override
  String get validationNoBooks => 'Add at least one book to the order.';

  @override
  String get fieldName => 'name';

  @override
  String get fieldPhone => 'phone number';

  @override
  String get fieldPassword => 'password';

  @override
  String get fieldPasswordConfirmation => 'password confirmation';

  @override
  String get fieldCategory => 'category';

  @override
  String get fieldTitle => 'book title';

  @override
  String get fieldAuthor => 'author';

  @override
  String get fieldDescription => 'description';

  @override
  String get fieldPrice => 'price';

  @override
  String get fieldQuantity => 'quantity';

  @override
  String get fieldReturnDate => 'return date';

  @override
  String get appName => 'Safahat';

  @override
  String get welcome => 'Hello,';

  @override
  String get login => 'Log in';

  @override
  String get loginSubtitle => 'Welcome back to your library';

  @override
  String get noAccount => 'Don\'t have an account?';

  @override
  String get signUpNow => 'Sign up';

  @override
  String get phoneLabel => 'Phone number';

  @override
  String get passwordLabel => 'Password';

  @override
  String get forgotPassword => 'Forgot password?';

  @override
  String enterCode(Object length) {
    return 'Enter the $length-digit code';
  }

  @override
  String get codeSent => 'A new code was sent';

  @override
  String get verifyTitle => 'Verify account';

  @override
  String codeSentTo(Object phone) {
    return 'Enter the code sent to $phone';
  }

  @override
  String get confirm => 'Confirm';

  @override
  String resendAfter(Object seconds) {
    return 'Resend in $seconds seconds';
  }

  @override
  String get resendCode => 'Resend code';

  @override
  String verificationCode(Object code) {
    return 'Verification code: $code';
  }

  @override
  String get enterFullName => 'Please enter your full name';

  @override
  String get pleaseConfirmPassword => 'Please confirm your password';

  @override
  String get passwordsMismatch => 'Passwords do not match';

  @override
  String get createAccount => 'Create account';

  @override
  String get registerSubtitle => 'Create your account and start reading';

  @override
  String get haveAccount => 'Have an account?';

  @override
  String get fullName => 'Full name';

  @override
  String get nameHint => 'Enter your name';

  @override
  String get confirmPasswordLabel => 'Confirm password';

  @override
  String get passwordRequired => 'Password is required';

  @override
  String get passwordShort => 'Password is too short';

  @override
  String get phoneRequired => 'Please enter your phone number';

  @override
  String get phoneInvalid => 'Enter a valid phone number (e.g. 0999999999)';

  @override
  String get bookUnavailableNow => 'This book is currently unavailable';

  @override
  String get alreadyInOrder => 'This book is already in your order';

  @override
  String get addedToOrder => 'Book added to your order';

  @override
  String get pickDates => 'Choose a return date for each book';

  @override
  String get cashOnDelivery => 'Cash on delivery';

  @override
  String get orderSent => 'Your order was sent';

  @override
  String get awaitingApproval => 'Waiting for library approval';

  @override
  String get orderNumber => 'Order number';

  @override
  String get viewMyOrders => 'View my orders';

  @override
  String get backHome => 'Back to home';

  @override
  String get address => 'Address';

  @override
  String get addressHint => 'Damascus, Mazzeh, Al Jalaa Street';

  @override
  String get paymentInfo => 'Payment information';

  @override
  String get cashOrCard => 'Cash or payment card';

  @override
  String get notes => 'Notes';

  @override
  String get notesHint => 'Add a note for the library (optional)';

  @override
  String booksNumber(Object count) {
    return 'Books: $count';
  }

  @override
  String total(Object amount) {
    return 'Total $amount';
  }

  @override
  String get sendOrder => 'Send order';

  @override
  String get returnDate => 'Return date';

  @override
  String get chooseReturnDate => 'Choose a return date';

  @override
  String get myCart => 'My cart';

  @override
  String booksCount(Object count) {
    return '$count books';
  }

  @override
  String get emptyCart => 'Your cart is empty';

  @override
  String get emptyCartHint => 'Add books to start a new reading journey';

  @override
  String get browseBooks => 'Browse books';

  @override
  String get favorites => 'Favorites';

  @override
  String get noSearchResults => 'No results match your search';

  @override
  String get searchFavorites => 'Search favorites';

  @override
  String get available => 'Available';

  @override
  String get unavailable => 'Unavailable';

  @override
  String get noFavorites => 'No favorite books yet';

  @override
  String get favoritesHint => 'Tap the heart to save books you love';

  @override
  String get retry => 'Retry';

  @override
  String get noCategoryBooks => 'No books in this category';

  @override
  String get currency => 'SYP';

  @override
  String get addToOrder => 'Add to order';

  @override
  String get currentlyUnavailable => 'Currently unavailable';

  @override
  String get noDescription => 'No description for this book';

  @override
  String get showLess => 'Show less';

  @override
  String get readMore => 'Read more';

  @override
  String get bookDescription => 'Description';

  @override
  String availableQuantity(Object quantity) {
    return 'Available copies: $quantity';
  }

  @override
  String get all => 'All';

  @override
  String get searchBooks => 'Search by title, author or category';

  @override
  String get home => 'Home';

  @override
  String get myOrders => 'My orders';

  @override
  String get account => 'Account';

  @override
  String get borrower => 'Borrower';

  @override
  String get orderDate => 'Order date';

  @override
  String booksTitle(Object count) {
    return 'Books ($count)';
  }

  @override
  String returnDateValue(Object date) {
    return 'Return date $date';
  }

  @override
  String get deliveryLocation => 'Delivery location';

  @override
  String get locationSet => 'Location set on the map';

  @override
  String get locationNotSet => 'No delivery location set';

  @override
  String get payment => 'Payment';

  @override
  String get markPaid => 'Mark as paid';

  @override
  String get markUnpaid => 'Mark as unpaid';

  @override
  String get orderDelivered => 'Order delivered';

  @override
  String updateStatusTo(Object status) {
    return 'Update status to: $status';
  }

  @override
  String get confirmReceipt => 'Confirm receipt';

  @override
  String get awaitingShipment => 'Waiting for shipment';

  @override
  String get orderReceived => 'Order received';

  @override
  String get archiveEmpty => 'The archive is empty';

  @override
  String get noCurrentOrders => 'No current orders';

  @override
  String get overdue => 'Overdue';

  @override
  String get dueToday => 'Due today';

  @override
  String get oneDayLeft => '1 day left to return';

  @override
  String get twoDaysLeft => '2 days left to return';

  @override
  String daysLeft(Object days) {
    return '$days days left to return';
  }

  @override
  String receivedOn(Object date) {
    return 'Received $date';
  }

  @override
  String returnedOn(Object date) {
    return 'Returned $date';
  }

  @override
  String get returned => 'Returned';

  @override
  String orderTitle(Object number) {
    return 'Order #$number';
  }

  @override
  String orderSummary(Object date, Object count) {
    return '$date · $count books';
  }

  @override
  String get orderPrepared => 'Your order is prepared';

  @override
  String get orderOnWay => 'Your order is on the way';

  @override
  String get awaitingConfirm => 'Waiting for receipt confirmation';

  @override
  String get searchOrders => 'Search by title or author';

  @override
  String get currentOrders => 'Current orders';

  @override
  String get archive => 'Archive';

  @override
  String get logout => 'Log out';

  @override
  String get logoutQuestion => 'Do you want to log out?';

  @override
  String get cancel => 'Cancel';

  @override
  String get exit => 'Log out';

  @override
  String get appearance => 'Appearance';

  @override
  String get language => 'Language';

  @override
  String get faq => 'FAQ';

  @override
  String get editName => 'Edit name';

  @override
  String get save => 'Save';

  @override
  String get pickFromGallery => 'Choose from gallery';

  @override
  String get deletePhoto => 'Remove photo';

  @override
  String get editProfile => 'Edit profile';

  @override
  String get light => 'Light';

  @override
  String get dark => 'Dark';

  @override
  String get system => 'System';

  @override
  String get slogan => 'Borrow books easily';

  @override
  String get month1 => 'January';

  @override
  String get month2 => 'February';

  @override
  String get month3 => 'March';

  @override
  String get month4 => 'April';

  @override
  String get month5 => 'May';

  @override
  String get month6 => 'June';

  @override
  String get month7 => 'July';

  @override
  String get month8 => 'August';

  @override
  String get month9 => 'September';

  @override
  String get month10 => 'October';

  @override
  String get month11 => 'November';

  @override
  String get month12 => 'December';

  @override
  String get faqQ1 => 'How do I borrow a book?';

  @override
  String get faqA1 =>
      'Open the book page and tap \"Add to order\", then in your cart choose a return date for each book and send the order.';

  @override
  String get faqQ2 => 'How do I track my order?';

  @override
  String get faqA2 =>
      'In the \"My orders\" tab. An order goes through three statuses: Preparing, Shipped, then Received.';

  @override
  String get faqQ3 => 'What do I do when the books arrive?';

  @override
  String get faqA3 => 'Open the order details and tap \"Confirm receipt\".';

  @override
  String get faqQ4 => 'How do I pay?';

  @override
  String get faqA4 => 'Payment is on delivery.';

  @override
  String get faqQ5 => 'What if I return a book late?';

  @override
  String get faqA5 =>
      'You cannot place a new order until the overdue books are returned.';

  @override
  String get faqQ6 => 'How do I save a book to favorites?';

  @override
  String get faqA6 =>
      'Tap the heart icon and you will find it in the \"Favorites\" tab.';

  @override
  String get faqQ7 => 'How do I change my name or photo?';

  @override
  String get faqA7 =>
      'In the \"Account\" tab: \"Edit profile\" changes your name, and the camera icon changes your photo.';

  @override
  String get categoryNovels => 'Novels';

  @override
  String get categoryScience => 'Science';

  @override
  String get categoryHistory => 'History';

  @override
  String get categorySelfHelp => 'Self-development';

  @override
  String get categoryProgramming => 'Programming';
}
