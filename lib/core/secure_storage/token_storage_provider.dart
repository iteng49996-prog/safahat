import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:safahat/core/secure_storage/secure_storage_implementation.dart';
import 'package:safahat/core/secure_storage/secure_storage_interface.dart';

final TokenStorage tokenStorage =
SecureTokenStorage(const FlutterSecureStorage());