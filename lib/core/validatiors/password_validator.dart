import 'package:safahat/core/localization/tr.dart';
String? validatePassword(String? value) {
  if (value == null || value.trim().isEmpty) {
    return tr.passwordRequired;
  }
  if (value.length < 8) {
    return tr.passwordShort;
  }
  return null;
}