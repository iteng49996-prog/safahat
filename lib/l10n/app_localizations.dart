import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
  ];

  /// No description provided for @statusPreparing.
  ///
  /// In en, this message translates to:
  /// **'Preparing'**
  String get statusPreparing;

  /// No description provided for @statusShipped.
  ///
  /// In en, this message translates to:
  /// **'Shipped'**
  String get statusShipped;

  /// No description provided for @statusReceived.
  ///
  /// In en, this message translates to:
  /// **'Received'**
  String get statusReceived;

  /// No description provided for @paymentUnpaid.
  ///
  /// In en, this message translates to:
  /// **'Unpaid'**
  String get paymentUnpaid;

  /// No description provided for @paymentPaid.
  ///
  /// In en, this message translates to:
  /// **'Paid'**
  String get paymentPaid;

  /// No description provided for @authRegistered.
  ///
  /// In en, this message translates to:
  /// **'Registered successfully.'**
  String get authRegistered;

  /// No description provided for @authInvalidCredentials.
  ///
  /// In en, this message translates to:
  /// **'Invalid phone number or password.'**
  String get authInvalidCredentials;

  /// No description provided for @authLoggedIn.
  ///
  /// In en, this message translates to:
  /// **'Logged in successfully.'**
  String get authLoggedIn;

  /// No description provided for @authLoggedOut.
  ///
  /// In en, this message translates to:
  /// **'Logged out successfully.'**
  String get authLoggedOut;

  /// No description provided for @authorizationDenied.
  ///
  /// In en, this message translates to:
  /// **'You are not authorized to perform this action.'**
  String get authorizationDenied;

  /// No description provided for @errorUnauthenticated.
  ///
  /// In en, this message translates to:
  /// **'You are not logged in.'**
  String get errorUnauthenticated;

  /// No description provided for @errorNotFound.
  ///
  /// In en, this message translates to:
  /// **'The requested item was not found.'**
  String get errorNotFound;

  /// No description provided for @favoritesAdded.
  ///
  /// In en, this message translates to:
  /// **'Book added to favorites successfully.'**
  String get favoritesAdded;

  /// No description provided for @favoritesRemoved.
  ///
  /// In en, this message translates to:
  /// **'Book removed from favorites successfully.'**
  String get favoritesRemoved;

  /// No description provided for @notificationsMarkedRead.
  ///
  /// In en, this message translates to:
  /// **'Notification marked as read.'**
  String get notificationsMarkedRead;

  /// No description provided for @ordersOverdueBooks.
  ///
  /// In en, this message translates to:
  /// **'You have overdue books. Please return them before placing a new order.'**
  String get ordersOverdueBooks;

  /// No description provided for @ordersAvailableCopies.
  ///
  /// In en, this message translates to:
  /// **'Only {available} copies of \"{book}\" are available.'**
  String ordersAvailableCopies(int available, String book);

  /// No description provided for @ordersNotYourOrder.
  ///
  /// In en, this message translates to:
  /// **'This is not your order.'**
  String get ordersNotYourOrder;

  /// No description provided for @ordersReceiveOnly.
  ///
  /// In en, this message translates to:
  /// **'You can only mark an order as received.'**
  String get ordersReceiveOnly;

  /// No description provided for @ordersInvalidStatusTransition.
  ///
  /// In en, this message translates to:
  /// **'Cannot change status from {from} to {to}.'**
  String ordersInvalidStatusTransition(String from, String to);

  /// No description provided for @ordersNotEnoughCopies.
  ///
  /// In en, this message translates to:
  /// **'Not enough copies of \"{book}\".'**
  String ordersNotEnoughCopies(String book);

  /// No description provided for @ordersNewRequestTitle.
  ///
  /// In en, this message translates to:
  /// **'New Borrow Request'**
  String get ordersNewRequestTitle;

  /// No description provided for @ordersNewRequestBody.
  ///
  /// In en, this message translates to:
  /// **'{name} placed a new borrow request #{orderId}.'**
  String ordersNewRequestBody(String name, int orderId);

  /// No description provided for @remindersDueSoonTitle.
  ///
  /// In en, this message translates to:
  /// **'Book Return Reminder'**
  String get remindersDueSoonTitle;

  /// No description provided for @remindersDueSoonBody.
  ///
  /// In en, this message translates to:
  /// **'You have 2 days left to return \"{book}\".'**
  String remindersDueSoonBody(String book);

  /// No description provided for @remindersDueTodayTitle.
  ///
  /// In en, this message translates to:
  /// **'Book Return Due Today'**
  String get remindersDueTodayTitle;

  /// No description provided for @remindersDueTodayBody.
  ///
  /// In en, this message translates to:
  /// **'Today is the return date for \"{book}\". Please return it on time.'**
  String remindersDueTodayBody(String book);

  /// No description provided for @validationRequired.
  ///
  /// In en, this message translates to:
  /// **'The {field} is required.'**
  String validationRequired(String field);

  /// No description provided for @validationMinLength.
  ///
  /// In en, this message translates to:
  /// **'The {field} must be at least {min} characters.'**
  String validationMinLength(String field, int min);

  /// No description provided for @validationConfirmed.
  ///
  /// In en, this message translates to:
  /// **'The {field} confirmation does not match.'**
  String validationConfirmed(String field);

  /// No description provided for @validationNumber.
  ///
  /// In en, this message translates to:
  /// **'The {field} must be a number.'**
  String validationNumber(String field);

  /// No description provided for @validationMinValue.
  ///
  /// In en, this message translates to:
  /// **'The {field} must be at least {min}.'**
  String validationMinValue(String field, int min);

  /// No description provided for @validationDateAfterToday.
  ///
  /// In en, this message translates to:
  /// **'The {field} must be a date after today.'**
  String validationDateAfterToday(String field);

  /// No description provided for @validationNoBooks.
  ///
  /// In en, this message translates to:
  /// **'Add at least one book to the order.'**
  String get validationNoBooks;

  /// No description provided for @fieldName.
  ///
  /// In en, this message translates to:
  /// **'name'**
  String get fieldName;

  /// No description provided for @fieldPhone.
  ///
  /// In en, this message translates to:
  /// **'phone number'**
  String get fieldPhone;

  /// No description provided for @fieldPassword.
  ///
  /// In en, this message translates to:
  /// **'password'**
  String get fieldPassword;

  /// No description provided for @fieldPasswordConfirmation.
  ///
  /// In en, this message translates to:
  /// **'password confirmation'**
  String get fieldPasswordConfirmation;

  /// No description provided for @fieldCategory.
  ///
  /// In en, this message translates to:
  /// **'category'**
  String get fieldCategory;

  /// No description provided for @fieldTitle.
  ///
  /// In en, this message translates to:
  /// **'book title'**
  String get fieldTitle;

  /// No description provided for @fieldAuthor.
  ///
  /// In en, this message translates to:
  /// **'author'**
  String get fieldAuthor;

  /// No description provided for @fieldDescription.
  ///
  /// In en, this message translates to:
  /// **'description'**
  String get fieldDescription;

  /// No description provided for @fieldPrice.
  ///
  /// In en, this message translates to:
  /// **'price'**
  String get fieldPrice;

  /// No description provided for @fieldQuantity.
  ///
  /// In en, this message translates to:
  /// **'quantity'**
  String get fieldQuantity;

  /// No description provided for @fieldReturnDate.
  ///
  /// In en, this message translates to:
  /// **'return date'**
  String get fieldReturnDate;

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'Safahat'**
  String get appName;

  /// No description provided for @welcome.
  ///
  /// In en, this message translates to:
  /// **'Hello,'**
  String get welcome;

  /// No description provided for @login.
  ///
  /// In en, this message translates to:
  /// **'Log in'**
  String get login;

  /// No description provided for @loginSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Welcome back to your library'**
  String get loginSubtitle;

  /// No description provided for @noAccount.
  ///
  /// In en, this message translates to:
  /// **'Don\'t have an account?'**
  String get noAccount;

  /// No description provided for @signUpNow.
  ///
  /// In en, this message translates to:
  /// **'Sign up'**
  String get signUpNow;

  /// No description provided for @phoneLabel.
  ///
  /// In en, this message translates to:
  /// **'Phone number'**
  String get phoneLabel;

  /// No description provided for @passwordLabel.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get passwordLabel;

  /// No description provided for @forgotPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot password?'**
  String get forgotPassword;

  /// No description provided for @enterCode.
  ///
  /// In en, this message translates to:
  /// **'Enter the {length}-digit code'**
  String enterCode(Object length);

  /// No description provided for @codeSent.
  ///
  /// In en, this message translates to:
  /// **'A new code was sent'**
  String get codeSent;

  /// No description provided for @verifyTitle.
  ///
  /// In en, this message translates to:
  /// **'Verify account'**
  String get verifyTitle;

  /// No description provided for @codeSentTo.
  ///
  /// In en, this message translates to:
  /// **'Enter the code sent to {phone}'**
  String codeSentTo(Object phone);

  /// No description provided for @confirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirm;

  /// No description provided for @resendAfter.
  ///
  /// In en, this message translates to:
  /// **'Resend in {seconds} seconds'**
  String resendAfter(Object seconds);

  /// No description provided for @resendCode.
  ///
  /// In en, this message translates to:
  /// **'Resend code'**
  String get resendCode;

  /// No description provided for @verificationCode.
  ///
  /// In en, this message translates to:
  /// **'Verification code: {code}'**
  String verificationCode(Object code);

  /// No description provided for @enterFullName.
  ///
  /// In en, this message translates to:
  /// **'Please enter your full name'**
  String get enterFullName;

  /// No description provided for @pleaseConfirmPassword.
  ///
  /// In en, this message translates to:
  /// **'Please confirm your password'**
  String get pleaseConfirmPassword;

  /// No description provided for @passwordsMismatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match'**
  String get passwordsMismatch;

  /// No description provided for @createAccount.
  ///
  /// In en, this message translates to:
  /// **'Create account'**
  String get createAccount;

  /// No description provided for @registerSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Create your account and start reading'**
  String get registerSubtitle;

  /// No description provided for @haveAccount.
  ///
  /// In en, this message translates to:
  /// **'Have an account?'**
  String get haveAccount;

  /// No description provided for @fullName.
  ///
  /// In en, this message translates to:
  /// **'Full name'**
  String get fullName;

  /// No description provided for @nameHint.
  ///
  /// In en, this message translates to:
  /// **'Enter your name'**
  String get nameHint;

  /// No description provided for @confirmPasswordLabel.
  ///
  /// In en, this message translates to:
  /// **'Confirm password'**
  String get confirmPasswordLabel;

  /// No description provided for @passwordRequired.
  ///
  /// In en, this message translates to:
  /// **'Password is required'**
  String get passwordRequired;

  /// No description provided for @passwordShort.
  ///
  /// In en, this message translates to:
  /// **'Password is too short'**
  String get passwordShort;

  /// No description provided for @phoneRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter your phone number'**
  String get phoneRequired;

  /// No description provided for @phoneInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid phone number (e.g. 0999999999)'**
  String get phoneInvalid;

  /// No description provided for @bookUnavailableNow.
  ///
  /// In en, this message translates to:
  /// **'This book is currently unavailable'**
  String get bookUnavailableNow;

  /// No description provided for @alreadyInOrder.
  ///
  /// In en, this message translates to:
  /// **'This book is already in your order'**
  String get alreadyInOrder;

  /// No description provided for @addedToOrder.
  ///
  /// In en, this message translates to:
  /// **'Book added to your order'**
  String get addedToOrder;

  /// No description provided for @pickDates.
  ///
  /// In en, this message translates to:
  /// **'Choose a return date for each book'**
  String get pickDates;

  /// No description provided for @cashOnDelivery.
  ///
  /// In en, this message translates to:
  /// **'Cash on delivery'**
  String get cashOnDelivery;

  /// No description provided for @orderSent.
  ///
  /// In en, this message translates to:
  /// **'Your order was sent'**
  String get orderSent;

  /// No description provided for @awaitingApproval.
  ///
  /// In en, this message translates to:
  /// **'Waiting for library approval'**
  String get awaitingApproval;

  /// No description provided for @orderNumber.
  ///
  /// In en, this message translates to:
  /// **'Order number'**
  String get orderNumber;

  /// No description provided for @viewMyOrders.
  ///
  /// In en, this message translates to:
  /// **'View my orders'**
  String get viewMyOrders;

  /// No description provided for @backHome.
  ///
  /// In en, this message translates to:
  /// **'Back to home'**
  String get backHome;

  /// No description provided for @address.
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get address;

  /// No description provided for @addressHint.
  ///
  /// In en, this message translates to:
  /// **'Damascus, Mazzeh, Al Jalaa Street'**
  String get addressHint;

  /// No description provided for @paymentInfo.
  ///
  /// In en, this message translates to:
  /// **'Payment information'**
  String get paymentInfo;

  /// No description provided for @cashOrCard.
  ///
  /// In en, this message translates to:
  /// **'Cash or payment card'**
  String get cashOrCard;

  /// No description provided for @notes.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get notes;

  /// No description provided for @notesHint.
  ///
  /// In en, this message translates to:
  /// **'Add a note for the library (optional)'**
  String get notesHint;

  /// No description provided for @booksNumber.
  ///
  /// In en, this message translates to:
  /// **'Books: {count}'**
  String booksNumber(Object count);

  /// No description provided for @total.
  ///
  /// In en, this message translates to:
  /// **'Total {amount}'**
  String total(Object amount);

  /// No description provided for @sendOrder.
  ///
  /// In en, this message translates to:
  /// **'Send order'**
  String get sendOrder;

  /// No description provided for @returnDate.
  ///
  /// In en, this message translates to:
  /// **'Return date'**
  String get returnDate;

  /// No description provided for @chooseReturnDate.
  ///
  /// In en, this message translates to:
  /// **'Choose a return date'**
  String get chooseReturnDate;

  /// No description provided for @myCart.
  ///
  /// In en, this message translates to:
  /// **'My cart'**
  String get myCart;

  /// No description provided for @booksCount.
  ///
  /// In en, this message translates to:
  /// **'{count} books'**
  String booksCount(Object count);

  /// No description provided for @emptyCart.
  ///
  /// In en, this message translates to:
  /// **'Your cart is empty'**
  String get emptyCart;

  /// No description provided for @emptyCartHint.
  ///
  /// In en, this message translates to:
  /// **'Add books to start a new reading journey'**
  String get emptyCartHint;

  /// No description provided for @browseBooks.
  ///
  /// In en, this message translates to:
  /// **'Browse books'**
  String get browseBooks;

  /// No description provided for @favorites.
  ///
  /// In en, this message translates to:
  /// **'Favorites'**
  String get favorites;

  /// No description provided for @noSearchResults.
  ///
  /// In en, this message translates to:
  /// **'No results match your search'**
  String get noSearchResults;

  /// No description provided for @searchFavorites.
  ///
  /// In en, this message translates to:
  /// **'Search favorites'**
  String get searchFavorites;

  /// No description provided for @available.
  ///
  /// In en, this message translates to:
  /// **'Available'**
  String get available;

  /// No description provided for @unavailable.
  ///
  /// In en, this message translates to:
  /// **'Unavailable'**
  String get unavailable;

  /// No description provided for @noFavorites.
  ///
  /// In en, this message translates to:
  /// **'No favorite books yet'**
  String get noFavorites;

  /// No description provided for @favoritesHint.
  ///
  /// In en, this message translates to:
  /// **'Tap the heart to save books you love'**
  String get favoritesHint;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @noCategoryBooks.
  ///
  /// In en, this message translates to:
  /// **'No books in this category'**
  String get noCategoryBooks;

  /// No description provided for @currency.
  ///
  /// In en, this message translates to:
  /// **'SYP'**
  String get currency;

  /// No description provided for @addToOrder.
  ///
  /// In en, this message translates to:
  /// **'Add to order'**
  String get addToOrder;

  /// No description provided for @currentlyUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Currently unavailable'**
  String get currentlyUnavailable;

  /// No description provided for @noDescription.
  ///
  /// In en, this message translates to:
  /// **'No description for this book'**
  String get noDescription;

  /// No description provided for @showLess.
  ///
  /// In en, this message translates to:
  /// **'Show less'**
  String get showLess;

  /// No description provided for @readMore.
  ///
  /// In en, this message translates to:
  /// **'Read more'**
  String get readMore;

  /// No description provided for @bookDescription.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get bookDescription;

  /// No description provided for @availableQuantity.
  ///
  /// In en, this message translates to:
  /// **'Available copies: {quantity}'**
  String availableQuantity(Object quantity);

  /// No description provided for @all.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get all;

  /// No description provided for @searchBooks.
  ///
  /// In en, this message translates to:
  /// **'Search by title, author or category'**
  String get searchBooks;

  /// No description provided for @home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// No description provided for @myOrders.
  ///
  /// In en, this message translates to:
  /// **'My orders'**
  String get myOrders;

  /// No description provided for @account.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get account;

  /// No description provided for @borrower.
  ///
  /// In en, this message translates to:
  /// **'Borrower'**
  String get borrower;

  /// No description provided for @orderDate.
  ///
  /// In en, this message translates to:
  /// **'Order date'**
  String get orderDate;

  /// No description provided for @booksTitle.
  ///
  /// In en, this message translates to:
  /// **'Books ({count})'**
  String booksTitle(Object count);

  /// No description provided for @returnDateValue.
  ///
  /// In en, this message translates to:
  /// **'Return date {date}'**
  String returnDateValue(Object date);

  /// No description provided for @deliveryLocation.
  ///
  /// In en, this message translates to:
  /// **'Delivery location'**
  String get deliveryLocation;

  /// No description provided for @locationSet.
  ///
  /// In en, this message translates to:
  /// **'Location set on the map'**
  String get locationSet;

  /// No description provided for @locationNotSet.
  ///
  /// In en, this message translates to:
  /// **'No delivery location set'**
  String get locationNotSet;

  /// No description provided for @payment.
  ///
  /// In en, this message translates to:
  /// **'Payment'**
  String get payment;

  /// No description provided for @markPaid.
  ///
  /// In en, this message translates to:
  /// **'Mark as paid'**
  String get markPaid;

  /// No description provided for @markUnpaid.
  ///
  /// In en, this message translates to:
  /// **'Mark as unpaid'**
  String get markUnpaid;

  /// No description provided for @orderDelivered.
  ///
  /// In en, this message translates to:
  /// **'Order delivered'**
  String get orderDelivered;

  /// No description provided for @updateStatusTo.
  ///
  /// In en, this message translates to:
  /// **'Update status to: {status}'**
  String updateStatusTo(Object status);

  /// No description provided for @confirmReceipt.
  ///
  /// In en, this message translates to:
  /// **'Confirm receipt'**
  String get confirmReceipt;

  /// No description provided for @awaitingShipment.
  ///
  /// In en, this message translates to:
  /// **'Waiting for shipment'**
  String get awaitingShipment;

  /// No description provided for @orderReceived.
  ///
  /// In en, this message translates to:
  /// **'Order received'**
  String get orderReceived;

  /// No description provided for @archiveEmpty.
  ///
  /// In en, this message translates to:
  /// **'The archive is empty'**
  String get archiveEmpty;

  /// No description provided for @noCurrentOrders.
  ///
  /// In en, this message translates to:
  /// **'No current orders'**
  String get noCurrentOrders;

  /// No description provided for @overdue.
  ///
  /// In en, this message translates to:
  /// **'Overdue'**
  String get overdue;

  /// No description provided for @dueToday.
  ///
  /// In en, this message translates to:
  /// **'Due today'**
  String get dueToday;

  /// No description provided for @oneDayLeft.
  ///
  /// In en, this message translates to:
  /// **'1 day left to return'**
  String get oneDayLeft;

  /// No description provided for @twoDaysLeft.
  ///
  /// In en, this message translates to:
  /// **'2 days left to return'**
  String get twoDaysLeft;

  /// No description provided for @daysLeft.
  ///
  /// In en, this message translates to:
  /// **'{days} days left to return'**
  String daysLeft(Object days);

  /// No description provided for @receivedOn.
  ///
  /// In en, this message translates to:
  /// **'Received {date}'**
  String receivedOn(Object date);

  /// No description provided for @returnedOn.
  ///
  /// In en, this message translates to:
  /// **'Returned {date}'**
  String returnedOn(Object date);

  /// No description provided for @returned.
  ///
  /// In en, this message translates to:
  /// **'Returned'**
  String get returned;

  /// No description provided for @orderTitle.
  ///
  /// In en, this message translates to:
  /// **'Order #{number}'**
  String orderTitle(Object number);

  /// No description provided for @orderSummary.
  ///
  /// In en, this message translates to:
  /// **'{date} · {count} books'**
  String orderSummary(Object date, Object count);

  /// No description provided for @orderPrepared.
  ///
  /// In en, this message translates to:
  /// **'Your order is prepared'**
  String get orderPrepared;

  /// No description provided for @orderOnWay.
  ///
  /// In en, this message translates to:
  /// **'Your order is on the way'**
  String get orderOnWay;

  /// No description provided for @awaitingConfirm.
  ///
  /// In en, this message translates to:
  /// **'Waiting for receipt confirmation'**
  String get awaitingConfirm;

  /// No description provided for @searchOrders.
  ///
  /// In en, this message translates to:
  /// **'Search by title or author'**
  String get searchOrders;

  /// No description provided for @currentOrders.
  ///
  /// In en, this message translates to:
  /// **'Current orders'**
  String get currentOrders;

  /// No description provided for @archive.
  ///
  /// In en, this message translates to:
  /// **'Archive'**
  String get archive;

  /// No description provided for @logout.
  ///
  /// In en, this message translates to:
  /// **'Log out'**
  String get logout;

  /// No description provided for @logoutQuestion.
  ///
  /// In en, this message translates to:
  /// **'Do you want to log out?'**
  String get logoutQuestion;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @exit.
  ///
  /// In en, this message translates to:
  /// **'Log out'**
  String get exit;

  /// No description provided for @appearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get appearance;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @faq.
  ///
  /// In en, this message translates to:
  /// **'FAQ'**
  String get faq;

  /// No description provided for @editName.
  ///
  /// In en, this message translates to:
  /// **'Edit name'**
  String get editName;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @pickFromGallery.
  ///
  /// In en, this message translates to:
  /// **'Choose from gallery'**
  String get pickFromGallery;

  /// No description provided for @deletePhoto.
  ///
  /// In en, this message translates to:
  /// **'Remove photo'**
  String get deletePhoto;

  /// No description provided for @editProfile.
  ///
  /// In en, this message translates to:
  /// **'Edit profile'**
  String get editProfile;

  /// No description provided for @light.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get light;

  /// No description provided for @dark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get dark;

  /// No description provided for @system.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get system;

  /// No description provided for @slogan.
  ///
  /// In en, this message translates to:
  /// **'Borrow books easily'**
  String get slogan;

  /// No description provided for @month1.
  ///
  /// In en, this message translates to:
  /// **'January'**
  String get month1;

  /// No description provided for @month2.
  ///
  /// In en, this message translates to:
  /// **'February'**
  String get month2;

  /// No description provided for @month3.
  ///
  /// In en, this message translates to:
  /// **'March'**
  String get month3;

  /// No description provided for @month4.
  ///
  /// In en, this message translates to:
  /// **'April'**
  String get month4;

  /// No description provided for @month5.
  ///
  /// In en, this message translates to:
  /// **'May'**
  String get month5;

  /// No description provided for @month6.
  ///
  /// In en, this message translates to:
  /// **'June'**
  String get month6;

  /// No description provided for @month7.
  ///
  /// In en, this message translates to:
  /// **'July'**
  String get month7;

  /// No description provided for @month8.
  ///
  /// In en, this message translates to:
  /// **'August'**
  String get month8;

  /// No description provided for @month9.
  ///
  /// In en, this message translates to:
  /// **'September'**
  String get month9;

  /// No description provided for @month10.
  ///
  /// In en, this message translates to:
  /// **'October'**
  String get month10;

  /// No description provided for @month11.
  ///
  /// In en, this message translates to:
  /// **'November'**
  String get month11;

  /// No description provided for @month12.
  ///
  /// In en, this message translates to:
  /// **'December'**
  String get month12;

  /// No description provided for @faqQ1.
  ///
  /// In en, this message translates to:
  /// **'How do I borrow a book?'**
  String get faqQ1;

  /// No description provided for @faqA1.
  ///
  /// In en, this message translates to:
  /// **'Open the book page and tap \"Add to order\", then in your cart choose a return date for each book and send the order.'**
  String get faqA1;

  /// No description provided for @faqQ2.
  ///
  /// In en, this message translates to:
  /// **'How do I track my order?'**
  String get faqQ2;

  /// No description provided for @faqA2.
  ///
  /// In en, this message translates to:
  /// **'In the \"My orders\" tab. An order goes through three statuses: Preparing, Shipped, then Received.'**
  String get faqA2;

  /// No description provided for @faqQ3.
  ///
  /// In en, this message translates to:
  /// **'What do I do when the books arrive?'**
  String get faqQ3;

  /// No description provided for @faqA3.
  ///
  /// In en, this message translates to:
  /// **'Open the order details and tap \"Confirm receipt\".'**
  String get faqA3;

  /// No description provided for @faqQ4.
  ///
  /// In en, this message translates to:
  /// **'How do I pay?'**
  String get faqQ4;

  /// No description provided for @faqA4.
  ///
  /// In en, this message translates to:
  /// **'Payment is on delivery.'**
  String get faqA4;

  /// No description provided for @faqQ5.
  ///
  /// In en, this message translates to:
  /// **'What if I return a book late?'**
  String get faqQ5;

  /// No description provided for @faqA5.
  ///
  /// In en, this message translates to:
  /// **'You cannot place a new order until the overdue books are returned.'**
  String get faqA5;

  /// No description provided for @faqQ6.
  ///
  /// In en, this message translates to:
  /// **'How do I save a book to favorites?'**
  String get faqQ6;

  /// No description provided for @faqA6.
  ///
  /// In en, this message translates to:
  /// **'Tap the heart icon and you will find it in the \"Favorites\" tab.'**
  String get faqA6;

  /// No description provided for @faqQ7.
  ///
  /// In en, this message translates to:
  /// **'How do I change my name or photo?'**
  String get faqQ7;

  /// No description provided for @faqA7.
  ///
  /// In en, this message translates to:
  /// **'In the \"Account\" tab: \"Edit profile\" changes your name, and the camera icon changes your photo.'**
  String get faqA7;

  /// No description provided for @categoryNovels.
  ///
  /// In en, this message translates to:
  /// **'Novels'**
  String get categoryNovels;

  /// No description provided for @categoryScience.
  ///
  /// In en, this message translates to:
  /// **'Science'**
  String get categoryScience;

  /// No description provided for @categoryHistory.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get categoryHistory;

  /// No description provided for @categorySelfHelp.
  ///
  /// In en, this message translates to:
  /// **'Self-development'**
  String get categorySelfHelp;

  /// No description provided for @categoryProgramming.
  ///
  /// In en, this message translates to:
  /// **'Programming'**
  String get categoryProgramming;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
