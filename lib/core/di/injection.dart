import 'package:get_it/get_it.dart';
import 'package:safahat/core/network/api_client.dart';
import 'package:safahat/core/secure_storage/secure_storage_interface.dart';
import 'package:safahat/core/secure_storage/token_storage_provider.dart';
import '../../features/auth/presentation/bloc/auth_cubit.dart';
import '../../features/home/presentation/bloc/home_cubit.dart';
import '../services/api/auth_api_service.dart';
import '../services/api/home_api_service.dart';

final sl = GetIt.instance;

void setupDI() {
  sl.registerLazySingleton<TokenStorage>(() => tokenStorage);
  sl.registerLazySingleton(() => ApiClient(sl()));
  sl.registerLazySingleton(() => AuthApiService(sl<ApiClient>().dio, sl()));
  sl.registerFactory(() => AuthCubit(authApiService: sl()));
  sl.registerLazySingleton(() => HomeApiService(sl<ApiClient>().dio));
  sl.registerFactory(() => HomeCubit(homeApiService: sl()));
}