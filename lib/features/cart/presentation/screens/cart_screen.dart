import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:safahat/core/di/injection.dart';
import 'package:safahat/core/resources/colors_and_styles.dart';
import 'package:safahat/core/state/state_value.dart';
import 'package:safahat/core/widget/gradient_button.dart';
import 'package:safahat/features/cart/domain/entities/cart_item.dart';
import 'package:safahat/features/cart/presentation/bloc/cart_cubit.dart';
import 'package:safahat/features/cart/presentation/bloc/cart_states.dart';
import 'package:safahat/features/cart/presentation/widgets/cart_book_card.dart';
import 'package:safahat/features/home/presentation/utils/price_formatter.dart';
import 'package:safahat/features/orders/presentation/screens/order_success_screen.dart';

import '../../../../core/routing/routing.dart';
import '../widgets/cart_body.dart';
import '../widgets/cart_header.dart';
import '../widgets/empty_cart.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: sl<CartCubit>(),
      child: const _CartView(),
    );
  }
}

class _CartView extends StatelessWidget {
  const _CartView();

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return Directionality(
      textDirection: Directionality.of(context),
      child: Scaffold(
        backgroundColor: colors.background,
        body: BlocConsumer<CartCubit, CartState>(
          listenWhen: (p, c) =>
              p.submitState != c.submitState ||
              p.createdOrderId != c.createdOrderId,
          listener: (context, state) {

            if (state.submitState == StateValue.error) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(state.submitMessage)),
              );
            }

            if (state.createdOrderId != null) {
              final id = state.createdOrderId!;
              context.read<CartCubit>().clearCreatedOrder();
              Navigator.pushReplacementNamed(context, Routes.orderSuccess, arguments: id);
            }
          },
          builder: (context, state) {
            return Column(
              children: [
                CartHeader(count: state.count),
                Expanded(
                  child: state.items.isEmpty
                      ? const EmptyCart()
                      : CartBody(state: state),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}





