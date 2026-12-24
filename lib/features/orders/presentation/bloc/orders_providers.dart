import 'package:safahat/core/di/injection.dart';
import 'package:safahat/features/orders/presentation/bloc/orders_cubit.dart';

/// نفس النسخة المسجّلة بـ injection.dart.
OrdersCubit get ordersCubit => sl<OrdersCubit>();
