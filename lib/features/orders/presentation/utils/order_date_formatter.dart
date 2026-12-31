import 'package:safahat/core/localization/tr.dart';
/// أسماء الشهور بالصيغة اللي بالتصميم
List<String> get _arabicMonths => [
  tr.month1,
  tr.month2,
  tr.month3,
  tr.month4,
  tr.month5,
  tr.month6,
  tr.month7,
  tr.month8,
  tr.month9,
  tr.month10,
  tr.month11,
  tr.month12,
];

/// مثال: 12 نيسان 2025
String formatArabicDate(DateTime date) {
  final d = date.toLocal();
  return '${d.day} ${_arabicMonths[d.month - 1]} ${d.year}';
}

/// نص الأيام المتبقية للإرجاع
String daysLeftText(int days) {
  if (days < 0) return tr.overdue;
  if (days == 0) return tr.dueToday;
  if (days == 1) return tr.oneDayLeft;
  if (days == 2) return tr.twoDaysLeft;
  return tr.daysLeft(days);
}

/// الباك بيتوقع التاريخ بصيغة yyyy-MM-dd
String toApiDate(DateTime date) {
  String two(int n) => n.toString().padLeft(2, '0');
  return '${date.year}-${two(date.month)}-${two(date.day)}';
}
