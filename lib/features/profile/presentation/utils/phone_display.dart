String formatPhoneForDisplay(String phone) {
  var digits = phone.trim();

  // نشيل الصفر من البداية: 0944123456 -> 944123456
  if (digits.startsWith('0')) digits = digits.substring(1);

  // إذا الشكل غير متوقع نعرض الرقم متل ما هو
  if (digits.length != 9) return phone;

  // نفصل 3-3-3 ونحط رمز البلد
  return '+963 ${digits.substring(0, 3)} '
      '${digits.substring(3, 6)} ${digits.substring(6)}';
}