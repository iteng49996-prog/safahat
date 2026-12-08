String? validatePassword(String? value) {
  if (value == null || value.trim().isEmpty) {
    return "كلمة السر مطلوبة";
  }
  if (value.length < 8) {
    return "كلمة المرور قصيرة";
  }
  return null;
}