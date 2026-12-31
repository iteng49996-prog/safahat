
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:safahat/core/di/injection.dart';
import 'package:safahat/core/widget/user_header.dart';
import 'package:safahat/features/cart/presentation/bloc/cart_cubit.dart';
import 'package:safahat/features/cart/presentation/bloc/cart_states.dart';


class CartAwareUserHeader extends StatelessWidget {
  const CartAwareUserHeader({
    super.key,
    required this.userName,
    this.avatarUrl,
    this.onNotificationsTap,
  });

  final String userName;
  final String? avatarUrl;
  final VoidCallback? onNotificationsTap;

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: sl<CartCubit>(),
      child: BlocBuilder<CartCubit, CartState>(
        builder: (context, state) {
          return UserHeader(
            userName: userName,
            avatarUrl: avatarUrl,
            cartCount: state.count,
         onCartTap: () {
            Navigator.pushNamed(context, '/cart');},
            onNotificationsTap: onNotificationsTap,
          );
        },
      ),
    );
  }
}
