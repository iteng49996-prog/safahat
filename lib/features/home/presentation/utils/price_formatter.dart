import 'package:safahat/core/localization/tr.dart';
String get kCurrencyLabel => tr.currency;

String formatPrice(num price) {
  final digits = price.round().toString();
  final withCommas = digits.replaceAllMapped(
    RegExp(r'\B(?=(\d{3})+(?!\d))'),
    (_) => ',',
  );
  return '$withCommas $kCurrencyLabel';
}
