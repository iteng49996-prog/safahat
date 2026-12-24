import 'package:flutter/material.dart';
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

/// البيانات اللي بتنمرر لصفحة التفاصيل
class OrderDetailsArgs {
  const OrderDetailsArgs({required this.order, required this.isOwner});

  final Order order;

  /// المالك يحدّث الحالة والدفع، والمستعير يأكد الاستلام بس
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
      textDirection: TextDirection.rtl,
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
            // أحدث نسخة من الطلب بعد أي تحديث
            // ما نستعمل orElse هون: الـ list runtime type بيكون OrderModel
            // وهاد بيسبب خطأ نوع مع دالة orElse.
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
                          padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
                          child: OrderStatusTimeline(status: order.status),
                        ),
                        _BooksSection(order: order),
                        _LocationRow(order: order),
                        _PaymentRow(order: order, isOwner: args.isOwner),
                        if (args.isOwner && order.borrowerName != null)
                          _InfoLine(
                            icon: Icons.person_outline_rounded,
                            title: 'المستعير',
                            value:
                                '${order.borrowerName} · ${order.borrowerPhone ?? ''}',
                          ),
                        _TotalRow(order: order),
                        const SizedBox(height: 24),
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

/// الأعلى: تاريخ الطلب + شارة الحالة
class _TopBar extends StatelessWidget {
  const _TopBar({required this.order});

  final Order order;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 56, 20, 8),
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'تاريخ الطلب',
                style: smallTextStyle.copyWith(
                  fontSize: 12,
                  color: colors.textGrey,
                ),
              ),
              Text(
                formatArabicDate(order.createdAt),
                style: smallTextStyle.copyWith(
                  fontSize: 15,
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

/// "الكتب (N)" + كل كتاب مع موعد إرجاعه (مطابق للتصميم)
class _BooksSection extends StatelessWidget {
  const _BooksSection({required this.order});

  final Order order;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'الكتب (${order.booksCount})',
            style: smallTextStyle.copyWith(
              fontSize: 17,
              fontWeight: FontWeight.w800,
              color: colors.textPrimary,
            ),
          ),
          const SizedBox(height: 12),
          for (final item in order.items) ...[
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: colors.background,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  SizedBox(
                    width: 48,
                    height: 66,
                    child: BookCover(book: item.book),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item.book.title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: smallTextStyle.copyWith(
                            fontSize: 15,
                            fontWeight: FontWeight.w800,
                            color: colors.textPrimary,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'موعد الإرجاع ${formatArabicDate(item.returnDate)}',
                          style: smallTextStyle.copyWith(
                            fontSize: 12,
                            color: colors.textPrimary,
                          ),
                        ),
                        if (!order.isArchived)
                          Text(
                            daysLeftText(item.daysLeft),
                            style: smallTextStyle.copyWith(
                              fontSize: 12,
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
            const SizedBox(height: 10),
          ],
        ],
      ),
    );
  }
}

/// سطر معلومات: أيقونة + عنوان + قيمة
class _InfoLine extends StatelessWidget {
  const _InfoLine({required this.icon, required this.title, required this.value});

  final IconData icon;
  final String title;
  final String value;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: colors.softTop,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: colors.primary, size: 22),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: smallTextStyle.copyWith(
                    fontSize: 12,
                    color: colors.textGrey,
                  ),
                ),
                Text(
                  value,
                  style: smallTextStyle.copyWith(
                    fontSize: 14,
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

/// موقع التوصيل (الباك بيخزن الإحداثيات بس، ما في نص عنوان)
class _LocationRow extends StatelessWidget {
  const _LocationRow({required this.order});

  final Order order;

  @override
  Widget build(BuildContext context) {
    return _InfoLine(
      icon: Icons.location_on_outlined,
      title: 'موقع التوصيل',
      value: order.latitude != null
          ? 'تم تحديد الموقع على الخريطة'
          : 'لم يتم تحديد موقع التوصيل',
    );
  }
}

/// الدفع + حالة الدفع (المالك يقدر يبدّلها)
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
      padding: const EdgeInsets.only(top: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: _InfoLine(
                  icon: Icons.credit_card_outlined,
                  title: 'الدفع',
                  value: order.paymentInfo ?? 'الدفع عند الاستلام',
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(right: 20),
                child: PaymentStatusChip(paid: paid),
              ),
            ],
          ),
          if (isOwner)
            Padding(
              padding: const EdgeInsets.only(top: 6, right: 74),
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
                      ? 'تحديد كمدفوع'
                      : 'تحديد كغير مدفوع',
                  style: smallTextStyle.copyWith(
                    fontSize: 13,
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

/// الإجمالي (بنفس الصف اللي بالتصميم)
class _TotalRow extends StatelessWidget {
  const _TotalRow({required this.order});

  final Order order;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 0),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: colors.background,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            Text(
              'عدد الكتب ${order.booksCount}',
              style: smallTextStyle.copyWith(color: colors.textGrey),
            ),
            const Spacer(),
            Text(
              'الإجمالي ${formatPrice(order.totalPrice)}',
              style: smallTextStyle.copyWith(
                fontSize: 16,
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

/// الزر السفلي:
/// - المستعير: "تأكيد الاستلام" لما الطلب "تم الإرسال"
/// - المالك: ينقل الطلب للمرحلة اللي بعدها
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
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 12),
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
      return const _DisabledButton(text: 'تم تسليم الطلب');
    }
    return _GradientActionButton(
      text: 'تحديث الحالة إلى: ${next.label}',
      isLoading: isUpdating,
      onPressed: () => cubit.advanceStatus(order),
    );
  }

  Widget _borrowerButton(Order order, bool isUpdating, OrdersCubit cubit) {
    return switch (order.status) {
      OrderStatus.shipped => _GradientActionButton(
          text: 'تأكيد الاستلام',
          isLoading: isUpdating,
          onPressed: () => cubit.markAsReceived(order),
        ),
      OrderStatus.preparing =>
        const _DisabledButton(text: 'بانتظار إرسال الطلب'),
      OrderStatus.received =>
        const _DisabledButton(text: 'تم استلام الطلب'),
    };
  }
}

/// زر متدرّج مع أيقونة صح (مثل التصميم)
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
      height: 54,
      decoration: BoxDecoration(
        gradient: buildGradient([colors.buttonStart, colors.buttonEnd]),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: isLoading ? null : onPressed,
          child: Center(
            child: isLoading
                ? const SizedBox(
                    width: 22,
                    height: 22,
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
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(width: 8),
                      const Icon(Icons.check_rounded,
                          color: Colors.white, size: 20),
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}

/// زر معطّل (نفس شكل زر "غير متوفر حالياً")
class _DisabledButton extends StatelessWidget {
  const _DisabledButton({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    return Container(
      height: 54,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: colors.disabled,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Text(
        text,
        style: smallTextStyle.copyWith(
          fontSize: 15,
          fontWeight: FontWeight.w800,
          color: colors.onDisabled,
        ),
      ),
    );
  }
}
