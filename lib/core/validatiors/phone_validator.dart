String? validatePhone(String? value) {
  if (value == null || (value = value.trim()).isEmpty) {
    return "يرجى إدخال رقم هاتفك";
  }

  final phoneRegex = RegExp(r'^09\d{8}$');
  if (!phoneRegex.hasMatch(value)) {
    return "يرجى إدخال رقم هاتف صحيح (مثال: 0999999999)";
  }

  return null;
}