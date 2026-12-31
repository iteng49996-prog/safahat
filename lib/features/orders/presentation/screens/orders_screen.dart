import 'package:safahat/core/localization/tr.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:safahat/core/resources/colors_and_styles.dart';
import 'package:safahat/core/state/state_value.dart';
import 'package:safahat/features/home/presentation/bloc/home_cubit.dart';
import 'package:safahat/features/home/presentation/bloc/home_states.dart';
import 'package:safahat/features/orders/domain/entities/order.dart';
import 'package:safahat/features/orders/presentation/bloc/orders_cubit.dart';
import 'package:safahat/features/orders/presentation/bloc/orders_providers.dart';
import 'package:safahat/features/orders/presentation/bloc/orders_states.dart';
import 'package:safahat/features/orders/presentation/screens/order_details_screen.dart';
import 'package:safahat/features/orders/presentation/widgets/archive_book_card.dart';
import 'package:safahat/features/cart/presentation/widgets/cart_aware_user_header.dart';
import 'package:safahat/features/orders/presentation/widgets/order_card.dart';
import 'package:safahat/features/orders/presentation/widgets/orders_filter_bar.dart';


class OrdersScreen extends StatelessWidget {
  const OrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: ordersCubit,
      child: const _OrdersView(),
    );
  }
}

class _OrdersView extends StatefulWidget {
  const _OrdersView();

  @override
  State<_OrdersView> createState() => _OrdersViewState();
}

class _OrdersViewState extends State<_OrdersView> {
  @override
  void initState() {
    super.initState();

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
        return ColoredBox(
          color: colors.background,
          child: Column(
            children: [
              CartAwareUserHeader(userName: user?.name ?? '', avatarUrl: user?.avatarUrl),
              Padding(
                padding: EdgeInsets.fromLTRB(20.w, 20.h, 20.w, 0),
                child: Column(
                  children: [
                    OrdersSearchField(onChanged: cubit.search),
                    SizedBox(height: 14.h),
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
              SizedBox(height: 16.h),
              Expanded(
                child: BlocBuilder<OrdersCubit, OrdersState>(
                  builder: (context, state) => _OrdersBody(
                    state: state,
                    isOwner: user?.isOwner ?? false,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _OrdersBody extends StatelessWidget {
  const _OrdersBody({required this.state, required this.isOwner});

  final OrdersState state;
  final bool isOwner;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<OrdersCubit>();
    final colors = AppColors.of(context);
    final noDataYet = state.orders.isEmpty;

    if (noDataYet &&
        (state.loadState == StateValue.init ||
            state.loadState == StateValue.loading)) {
      return const Center(child: CircularProgressIndicator());
    }

    if (noDataYet && state.loadState == StateValue.error) {
      return _CenterMessage(
        text: state.loadMessage,
        actionLabel: tr.retry,
        onAction: cubit.load,
      );
    }

    final isArchive = state.tab == OrdersTab.archive;
    final isEmpty = isArchive
        ? state.archivedItems.isEmpty
        : state.currentOrders.isEmpty;

    if (isEmpty) {
      return _CenterMessage(
        text: isArchive ? tr.archiveEmpty : tr.noCurrentOrders,
        textColor: colors.textGrey,
      );
    }

    return RefreshIndicator(
      onRefresh: cubit.load,
      child: isArchive
          ? ListView.separated(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: EdgeInsets.fromLTRB(20.w, 0, 20.w, 24.h),
        itemCount: state.archivedItems.length,
        separatorBuilder: (_, __) => SizedBox(height: 12.h),
        itemBuilder: (context, index) {
          final (order, item) = state.archivedItems[index];
          return ArchiveBookCard(
            order: order,
            item: item,
            onTap: () => _openDetails(context, order),
          );
        },
      )
          : ListView.separated(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: EdgeInsets.fromLTRB(20.w, 0, 20.w, 24.h),
        itemCount: state.currentOrders.length,
        separatorBuilder: (_, __) => SizedBox(height: 12.h),
        itemBuilder: (context, index) {
          final order = state.currentOrders[index];
          return OrderCard(
            order: order,
            onTap: () => _openDetails(context, order),
          );
        },
      ),
    );
  }

  void _openDetails(BuildContext context, Order order) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => OrderDetailsScreen(
          args: OrderDetailsArgs(order: order, isOwner: isOwner),
        ),
      ),
    );
  }
}

class _CenterMessage extends StatelessWidget {
  const _CenterMessage({
    required this.text,
    this.actionLabel,
    this.onAction,
    this.textColor,
  });

  final String text;
  final String? actionLabel;
  final VoidCallback? onAction;
  final Color? textColor;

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
            style: smallTextStyle.copyWith(
              color: textColor ?? colors.textGrey,
            ),
          ),
          if (actionLabel != null && onAction != null) ...[
            SizedBox(height: 12.h),
            TextButton(onPressed: onAction, child: Text(actionLabel!)),
          ],
        ],
      ),
    );
  }
}