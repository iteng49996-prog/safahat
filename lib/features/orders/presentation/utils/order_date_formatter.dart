/// أسماء الشهور بالصيغة اللي بالتصميم
const _arabicMonths = [
  'كانون الثاني',
  'شباط',
  'آذار',
  'نيسان',
  'أيار',
  'حزيران',
  'تموز',
  'آب',
  'أيلول',
  'تشرين الأول',
  'تشرين الثاني',
  'كانون الأول',
];

/// مثال: 12 نيسان 2025
String formatArabicDate(DateTime date) {
  final d = date.toLocal();
  return '${d.day} ${_arabicMonths[d.month - 1]} ${d.year}';
}

/// نص الأيام المتبقية للإرجاع
String daysLeftText(int days) {
  if (days < 0) return 'متأخر عن موعد الإرجاع';
  if (days == 0) return 'موعد الإرجاع اليوم';
  if (days == 1) return 'تبقى يوم واحد للإرجاع';
  if (days == 2) return 'تبقى يومان للإرجاع';
  return 'تبقى $days أيام للإرجاع';
}

/// الباك بيتوقع التاريخ بصيغة yyyy-MM-dd
String toApiDate(DateTime date) {
  String two(int n) => n.toString().padLeft(2, '0');
  return '${date.year}-${two(date.month)}-${two(date.day)}';
}
