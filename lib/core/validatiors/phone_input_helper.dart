
import 'package:safahat/core/validatiors/phone_validator.dart';

String phoneWithZero(String input) {
  final digits = input.trim();
  final withoutZero = digits.startsWith('0') ? digits.substring(1) : digits;
  return '0$withoutZero';
}

String? validatePhoneInput(String? input) {
  if (input == null || input.trim().isEmpty) return validatePhone('');
  return validatePhone(phoneWithZero(input));
}