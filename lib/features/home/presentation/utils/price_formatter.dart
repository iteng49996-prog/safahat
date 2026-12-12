const String kCurrencyLabel = 'ل.س';

/// 15500 -> "15,500 ل.س"
String formatPrice(num price) {
  final digits = price.round().toString();
  final withCommas = digits.replaceAllMapped(
    RegExp(r'\B(?=(\d{3})+(?!\d))'),
    (_) => ',',
  );
  return '$withCommas $kCurrencyLabel';
}
