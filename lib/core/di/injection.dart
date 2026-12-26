import 'package:get_it/get_it.dart';
import 'package:safahat/core/network/api_client.dart';
import 'package:safahat/core/secure_storage/secure_storage_interface.dart';
import 'package:safahat/core/secure_storage/token_storage_provider.dart';
import '../../features/auth/presentation/bloc/auth_cubit.dart';
import '../../features/favorites/data/datasources/local_favorites_datasource.dart';
import '../../features/favorites/presentation/bloc/favorites_cubit.dart';
import '../../features/home/data/datasource/home_local_data_source.dart';
import '../../features/home/presentation/bloc/home_cubit.dart';
import '../services/api/auth_api_service.dart';
import '../services/api/home_api_service.dart';
import 'package:safahat/features/home/data/repositories/home_repository_impl.dart';
import 'package:safahat/features/home/domain/repositories/home_repository.dart';
import '../../features/cart/presentation/bloc/cart_cubit.dart';
import '../../features/orders/data/datasources/orders_api_service.dart';
import '../../features/orders/presentation/bloc/orders_cubit.dart';
import 'package:safahat/features/orders/data/repositories/order_repository_impl.dart';
import 'package:safahat/features/orders/domain/repositories/orders_repository.dart';
import 'package:safahat/features/orders/domain/usecases/get_orders.dart';
import 'package:safahat/features/orders/domain/usecases/create_order.dart';
import 'package:safahat/features/orders/domain/usecases/update_order_status.dart';
import 'package:safahat/features/orders/domain/usecases/update_payment_status.dart';

final sl = GetIt.instance;

void setupDI() {
  sl.registerLazySingleton<TokenStorage>(() => tokenStorage);
  sl.registerLazySingleton(() => ApiClient(sl()));
  sl.registerLazySingleton(() => AuthApiService(sl<ApiClient>().dio, sl(), sl()));
  sl.registerFactory(() => AuthCubit(authApiService: sl()));
  sl.registerLazySingleton(() => HomeApiService(sl<ApiClient>().dio));
  sl.registerLazySingleton(() => HomeLocalDataSource());
  sl.registerLazySingleton<HomeRepository>(
    () => HomeRepositoryImpl(sl(), sl()),
  );
  sl.registerFactory(() => HomeCubit(repository: sl()));
  sl.registerLazySingleton(() => OrdersApiService(sl<ApiClient>().dio));

  sl.registerLazySingleton<OrdersRepository>(() => OrdersRepositoryImpl(sl()));

  sl.registerLazySingleton(() => GetOrders(sl()));
  sl.registerLazySingleton(() => CreateOrder(sl()));
  sl.registerLazySingleton(() => UpdateOrderStatus(sl()));
  sl.registerLazySingleton(() => UpdatePaymentStatus(sl()));

  sl.registerLazySingleton(() => CartCubit(createOrder: sl()));
  sl.registerLazySingleton(
    () => OrdersCubit(
      getOrders: sl(),
      updateOrderStatus: sl(),
      updatePayment: sl(),
    ),
  );

  sl.registerLazySingleton(() => FavoritesLocalDataSource());
  sl.registerLazySingleton(() => FavoritesCubit(local: sl()));

}