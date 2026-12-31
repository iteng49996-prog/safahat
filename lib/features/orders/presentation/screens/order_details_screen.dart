import 'package:safahat/core/localization/tr.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:safahat/core/resources/colors_and_styles.dart';
import 'package:safahat/features/home/presentation/utils/price_formatter.dart';
import 'package:safahat/features/home/presentation/widgets/book_cover.dart';
import 'package:safahat/features/orders/domain/entities/order.dart';
import 'package:safahat/features/orders/domain/entities/order_status.dart';
import 'package:safahat/features/orders/presentation/bloc/orders_cubit.dart';
import 'package:safahat/features/orders/presentation/bloc/orders_providers.dart';
import 'package:safahat/features/orders/presentation/bloc/orders_states.dart';
import 'package:safahat/features/orders/presentation/utils/order_date_formatter.dart';
import 'package:safahat/features/orders/presentation/widgets/order_chips.dart';
import 'package:safahat/features/orders/presentation/widgets/order_status_timeline.dart';


class OrderDetailsArgs {
  const OrderDetailsArgs({required this.order, required this.isOwner});

  final Order order;


  final bool isOwner;
}

class OrderDetailsScreen extends StatelessWidget {
  const OrderDetailsScreen({super.key, required this.args});

  final OrderDetailsArgs args;

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: ordersCubit,
      child: _OrderDetailsView(args: args),
    );
  }
}

class _OrderDetailsView extends StatelessWidget {
  const _OrderDetailsView({required this.args});

  final OrderDetailsArgs args;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return Directionality(
      textDirection: Directionality.of(context),
      child: Scaffold(
        backgroundColor: colors.card,
        body: BlocConsumer<OrdersCubit, OrdersState>(
          listenWhen: (p, c) =>
          c.actionMessage != null && c.actionMessage != p.actionMessage,
          listener: (context, state) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.actionMessage!)),
            );
            context.read<OrdersCubit>().clearActionMessage();
          },
          builder: (context, state) {

            final matches = state.orders.where((o) => o.id == args.order.id);
            final order = matches.isEmpty ? args.order : matches.first;
            final isUpdating = state.updatingOrderId == order.id;

            return Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _TopBar(order: order),
                        Padding(
                          padding: EdgeInsets.fromLTRB(20.w, 16.h, 20.w, 0),
                          child: OrderStatusTimeline(status: order.status),
                        ),
                        _BooksSection(order: order),
                        _LocationRow(order: order),
                        _PaymentRow(order: order, isOwner: args.isOwner),
                        if (args.isOwner && order.borrowerName != null)
                          _InfoLine(
                            icon: Icons.person_outline_rounded,
                            title: tr.borrower,
                            value:
                            '${order.borrowerName} · ${order.borrowerPhone ?? ''}',
                          ),
                        _TotalRow(order: order),
                        SizedBox(height: 24.h),
                      ],
                    ),
                  ),
                ),
                _ActionBar(
                  order: order,
                  isOwner: args.isOwner,
                  isUpdating: isUpdating,
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}


class _TopBar extends StatelessWidget {
  const _TopBar({required this.order});

  final Order order;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    return Padding(
      padding: EdgeInsets.fromLTRB(20.w, 56.h, 20.w, 8.h),
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                tr.orderDate,
                style: smallTextStyle.copyWith(
                  fontSize: 12.sp,
                  color: colors.textGrey,
                ),
              ),
              Text(
                formatArabicDate(order.createdAt),
                style: smallTextStyle.copyWith(
                  fontSize: 15.sp,
                  fontWeight: FontWeight.w800,
                  color: colors.textPrimary,
                ),
              ),
            ],
          ),
          const Spacer(),
          OrderStatusChip(status: order.status),
        ],
      ),
    );
  }
}


class _BooksSection extends StatelessWidget {
  const _BooksSection({required this.order});

  final Order order;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    return Padding(
      padding: EdgeInsets.fromLTRB(20.w, 20.h, 20.w, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            tr.booksTitle(order.booksCount),
            style: smallTextStyle.copyWith(
              fontSize: 17.sp,
              fontWeight: FontWeight.w800,
              color: colors.textPrimary,
            ),
          ),
          SizedBox(height: 12.h),
          for (final item in order.items) ...[
            Container(
              padding: EdgeInsets.all(12.r),
              decoration: BoxDecoration(
                color: colors.background,
                borderRadius: BorderRadius.circular(16.r),
              ),
              child: Row(
                children: [
                  SizedBox(
                    width: 48.r,
                    height: 66.r,
                    child: BookCover(book: item.book),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item.book.title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: smallTextStyle.copyWith(
                            fontSize: 15.sp,
                            fontWeight: FontWeight.w800,
                            color: colors.textPrimary,
                          ),
                        ),
                        SizedBox(height: 6.h),
                        Text(
                          tr.returnDateValue(formatArabicDate(item.returnDate)),
                          style: smallTextStyle.copyWith(
                            fontSize: 12.sp,
                            color: colors.textPrimary,
                          ),
                        ),
                        if (!order.isArchived)
                          Text(
                            daysLeftText(item.daysLeft),
                            style: smallTextStyle.copyWith(
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w600,
                              color: colors.error,
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 10.h),
          ],
        ],
      ),
    );
  }
}


class _InfoLine extends StatelessWidget {
  const _InfoLine({required this.icon, required this.title, required this.value});

  final IconData icon;
  final String title;
  final String value;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    return Padding(
      padding: EdgeInsets.fromLTRB(20.w, 20.h, 20.w, 0),
      child: Row(
        children: [
          Container(
            width: 42.r,
            height: 42.r,
            decoration: BoxDecoration(
              color: colors.softTop,
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Icon(icon, color: colors.primary, size: 22.r),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: smallTextStyle.copyWith(
                    fontSize: 12.sp,
                    color: colors.textGrey,
                  ),
                ),
                Text(
                  value,
                  style: smallTextStyle.copyWith(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w700,
                    color: colors.textPrimary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}


class _LocationRow extends StatelessWidget {
  const _LocationRow({required this.order});

  final Order order;

  @override
  Widget build(BuildContext context) {
    return _InfoLine(
      icon: Icons.location_on_outlined,
      title: tr.deliveryLocation,
      value: order.latitude != null
          ? tr.locationSet
          : tr.locationNotSet,
    );
  }
}


class _PaymentRow extends StatelessWidget {
  const _PaymentRow({required this.order, required this.isOwner});

  final Order order;
  final bool isOwner;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final paid = order.paymentStatus == PaymentStatus.paid;
    final nextPayment = order.paymentStatus.toggled;

    return Padding(
      padding: EdgeInsets.only(top: 20.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: _InfoLine(
                  icon: Icons.credit_card_outlined,
                  title: tr.payment,
                  value: order.paymentInfo ?? tr.cashOnDelivery,
                ),
              ),
              Padding(
                padding: EdgeInsets.only(right: 20.w,left: 20.w),
                child: PaymentStatusChip(paid: paid),
              ),
            ],
          ),
          if (isOwner)
            Padding(
              padding: EdgeInsets.only(top: 6.h, right: 74.w),
              child: TextButton(
                style: TextButton.styleFrom(
                  padding: EdgeInsets.zero,
                  minimumSize: Size.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                onPressed: () => context
                    .read<OrdersCubit>()
                    .updatePaymentStatus(order, nextPayment),
                child: Text(
                  nextPayment == PaymentStatus.paid
                      ? tr.markPaid
                      : tr.markUnpaid,
                  style: smallTextStyle.copyWith(
                    fontSize: 13.sp,
                    fontWeight: FontWeight.w700,
                    color: colors.primary,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}


class _TotalRow extends StatelessWidget {
  const _TotalRow({required this.order});

  final Order order;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    return Padding(
      padding: EdgeInsets.fromLTRB(20.w, 24.h, 20.w, 0),
      child: Container(
        padding: EdgeInsets.all(16.r),
        decoration: BoxDecoration(
          color: colors.background,
          borderRadius: BorderRadius.circular(16.r),
        ),
        child: Row(
          children: [
            Text(
              tr.booksNumber(order.booksCount),
              style: smallTextStyle.copyWith(color: colors.textGrey),
            ),
            const Spacer(),
            Text(
              tr.total(formatPrice(order.totalPrice)),
              style: smallTextStyle.copyWith(
                fontSize: 16.sp,
                fontWeight: FontWeight.w800,
                color: colors.primary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}


class _ActionBar extends StatelessWidget {
  const _ActionBar({
    required this.order,
    required this.isOwner,
    required this.isUpdating,
  });

  final Order order;
  final bool isOwner;
  final bool isUpdating;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<OrdersCubit>();
    final colors = AppColors.of(context);

    final Widget button = isOwner
        ? _ownerButton(order, isUpdating, cubit)
        : _borrowerButton(order, isUpdating, cubit);

    return Container(
      padding: EdgeInsets.fromLTRB(20.w, 12.h, 20.w, 12.h),
      decoration: BoxDecoration(
        color: colors.card,
        boxShadow: const [
          BoxShadow(
            color: Color(0x14000000),
            blurRadius: 12,
            offset: Offset(0, -4),
          ),
        ],
      ),
      child: SafeArea(top: false, child: button),
    );
  }

  Widget _ownerButton(Order order, bool isUpdating, OrdersCubit cubit) {
    final next = order.status.next;
    if (next == null) {
      return _DisabledButton(text: tr.orderDelivered);
    }
    return Builder(
      builder: (context) => _GradientActionButton(
        text: tr.updateStatusTo(next.label),
        isLoading: isUpdating,
        onPressed: () => cubit.advanceStatus(order),
      ),
    );
  }

  Widget _borrowerButton(Order order, bool isUpdating, OrdersCubit cubit) {
    return switch (order.status) {
      OrderStatus.shipped => _GradientActionButton(
        text: tr.confirmReceipt,
        isLoading: isUpdating,
        onPressed: () => cubit.markAsReceived(order),
      ),
      OrderStatus.preparing =>
      _DisabledButton(text: tr.awaitingShipment),
      OrderStatus.received =>
      _DisabledButton(text: tr.orderReceived),
    };
  }
}


class _GradientActionButton extends StatelessWidget {
  const _GradientActionButton({
    required this.text,
    required this.onPressed,
    this.isLoading = false,
  });

  final String text;
  final VoidCallback onPressed;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    return Container(
      height: 54.h,
      decoration: BoxDecoration(
        gradient: buildGradient([colors.buttonStart, colors.buttonEnd]),
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(16.r),
          onTap: isLoading ? null : onPressed,
          child: Center(
            child: isLoading
                ? SizedBox(
              width: 22.r,
              height: 22.r,
              child: CircularProgressIndicator(
                strokeWidth: 2.5,
                color: Colors.white,
              ),
            )
                : Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  text,
                  style: smallTextStyle.copyWith(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w800,
                    color: Colors.white,
                  ),
                ),
                SizedBox(width: 8.w),
                Icon(Icons.check_rounded,
                    color: Colors.white, size: 20.r),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _DisabledButton extends StatelessWidget {
  const _DisabledButton({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    return Container(
      height: 54.h,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: colors.disabled,
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Text(
        text,
        style: smallTextStyle.copyWith(
          fontSize: 15.sp,
          fontWeight: FontWeight.w800,
          color: colors.onDisabled,
        ),
      ),
    );
  }
}