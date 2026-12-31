import 'package:safahat/core/localization/tr.dart';
String? validatePhone(String? value) {
  if (value == null || (value = value.trim()).isEmpty) {
    return tr.phoneRequired;
  }

  final phoneRegex = RegExp(r'^09\d{8}$');
  if (!phoneRegex.hasMatch(value)) {
    return tr.phoneInvalid;
  }

  return null;
}