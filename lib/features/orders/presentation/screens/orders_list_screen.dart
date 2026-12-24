import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:safahat/core/di/injection.dart';
import 'package:safahat/core/resources/colors_and_styles.dart';
import 'package:safahat/features/cart/presentation/widgets/cart_aware_user_header.dart';
import 'package:safahat/features/home/presentation/bloc/home_cubit.dart';
import 'package:safahat/features/home/presentation/bloc/home_states.dart';
import 'package:safahat/features/orders/presentation/bloc/orders_cubit.dart';
import 'package:safahat/features/orders/presentation/bloc/orders_states.dart';
import 'package:safahat/features/orders/presentation/widgets/order_card.dart';
import 'package:safahat/features/orders/presentation/widgets/orders_filter_bar.dart';
import 'package:safahat/features/orders/presentation/screens/order_details_screen.dart';

/// تبويب "طلباتي" بالتطبيق (بديل عن OrdersScreen placeholder)
class OrdersListScreen extends StatelessWidget {
  const OrdersListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: sl<OrdersCubit>(),
      child: const _OrdersListView(),
    );
  }
}

class _OrdersListView extends StatefulWidget {
  const _OrdersListView();

  @override
  State<_OrdersListView> createState() => _OrdersListViewState();
}

class _OrdersListViewState extends State<_OrdersListView> {
  @override
  void initState() {
    super.initState();
    // أول ما تنفتح الصفحة نجيب الطلبات من الباك
    context.read<OrdersCubit>().load();
  }

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final cubit = context.read<OrdersCubit>();

    return BlocBuilder<HomeCubit, HomeState>(
      buildWhen: (p, c) => p.user != c.user,
      builder: (context, home) {
        final user = home.user;
        final isOwner = user?.isOwner ?? false;

        return ColoredBox(
          color: colors.background,
          child: Column(
            children: [
              CartAwareUserHeader(userName: user?.name ?? ''),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
                child: Column(
                  children: [
                    OrdersSearchField(onChanged: cubit.search),
                    const SizedBox(height: 14),
                    BlocBuilder<OrdersCubit, OrdersState>(
                      buildWhen: (p, c) => p.tab != c.tab,
                      builder: (context, state) => OrdersTabs(
                        selected: state.tab,
                        onSelected: cubit.selectTab,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Expanded(
                child: BlocBuilder<OrdersCubit, OrdersState>(
                  builder: (context, state) {
                    return _OrdersBody(state: state, isOwner: isOwner);
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

/// محتوى القائمة: تحميل / خطأ / فاضي / الطلبات
class _OrdersBody extends StatelessWidget {
  const _OrdersBody({required this.state, required this.isOwner});

  final OrdersState state;
  final bool isOwner;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<OrdersCubit>();
    final noOrdersYet = state.orders.isEmpty;

    if (noOrdersYet &&
        (state.loadState == StateValue.init ||
            state.loadState == StateValue.loading)) {
      return const Center(child: CircularProgressIndicator());
    }

    if (noOrdersYet && state.loadState == StateValue.error) {
      return _Message(
        text: state.loadMessage,
        actionLabel: 'إعادة المحاولة',
        onAction: cubit.load,
      );
    }

    final visible = state.currentOrders;
    if (visible.isEmpty) {
      return _Message(
        text: state.tab == OrdersTab.archive
            ? 'الأرشيف فاضي حالياً'
            : 'لا توجد طلبات حالية',
      );
    }

    return RefreshIndicator(
      onRefresh: cubit.load,
      child: ListView.separated(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
        itemCount: visible.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final order = visible[index];
          return OrderCard(
            order: order,
            
onTap: () {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) {
        return OrderDetailsScreen(
          args: OrderDetailsArgs(
            order: order,
            isOwner: isOwner,
          ),
        );
      },
    ),
  );
},

          );
        },
      ),
    );
  }
}

class _Message extends StatelessWidget {
  const _Message({required this.text, this.actionLabel, this.onAction});

  final String text;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            text,
            textAlign: TextAlign.center,
            style: smallTextStyle.copyWith(color: colors.textGrey),
          ),
          if (actionLabel != null && onAction != null) ...[
            const SizedBox(height: 12),
            TextButton(onPressed: onAction, child: Text(actionLabel!)),
          ],
        ],
      ),
    );
  }
}
