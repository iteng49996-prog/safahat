import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:safahat/core/di/injection.dart';
import 'package:safahat/core/resources/colors_and_styles.dart';
import 'package:safahat/core/routing/routing.dart';
import 'package:safahat/core/state/state_value.dart';
import 'package:safahat/core/widget/gradient_button.dart';
import 'package:safahat/features/cart/domain/entities/cart_item.dart';
import 'package:safahat/features/cart/presentation/bloc/cart_cubit.dart';
import 'package:safahat/features/cart/presentation/bloc/cart_states.dart';
import 'package:safahat/features/cart/presentation/widgets/cart_book_card.dart';
import 'package:safahat/features/home/presentation/utils/price_formatter.dart';
import 'package:safahat/features/orders/presentation/screens/order_success_screen.dart';

/// شاشة الطلبية (الكتب + مواعيد الإرجاع + الدفع + الإرسال)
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
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: colors.background,
        body: BlocConsumer<CartCubit, CartState>(
          listenWhen: (p, c) =>
              p.submitState != c.submitState ||
              p.createdOrderId != c.createdOrderId,
          listener: (context, state) {
            // خطأ بالإرسال (مثلاً موعد ناقص أو كتاب نفد)
            if (state.submitState == StateValue.error) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(state.submitMessage)),
              );
            }
            // نجح الإرسال: نروح لشاشة النجاح
            if (state.createdOrderId != null) {
              final id = state.createdOrderId!;
              context.read<CartCubit>().clearCreatedOrder();
            Navigator.pushReplacement(context, MaterialPageRoute(builder: (BuildContext context){
              return OrderSuccessScreen(orderId: id);
            }));
            }
          },
          builder: (context, state) {
            return Column(
              children: [
                _CartHeader(count: state.count),
                Expanded(
                  child: state.items.isEmpty
                      ? const _EmptyCart()
                      : _CartBody(state: state),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _CartHeader extends StatelessWidget {
  const _CartHeader({required this.count});

  final int count;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    return Container(
      decoration: BoxDecoration(
        gradient: buildGradient(
          [colors.headerTop, colors.headerBottom],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(12, 8, 20, 18),
          child: Row(
            children: [
              IconButton(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.arrow_forward_ios_rounded,
                    color: Colors.white, size: 20),
              ),
              Text(
                'طلبيتي',
                style: mainTextStyle.copyWith(
                  fontSize: 20,
                  color: Colors.white,
                ),
              ),
              const Spacer(),
              if (count > 0)
                Text(
                  '$count كتب',
                  style: smallTextStyle.copyWith(color: Colors.white70),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

/// حالة السلة الفاضية (تصميم: طلبتك فارغة)
class _EmptyCart extends StatelessWidget {
  const _EmptyCart();

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // ملاحظة: الرسمة الأصلية من التصميم صورة؛ هنا أيقونات مؤقتة
          // لحد ما تحطي الصورة كـ asset.
          Container(
            width: 170,
            height: 170,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: colors.softTop,
            ),
            child: Icon(Icons.menu_book_rounded,
                size: 72, color: colors.primary),
          ),
          const SizedBox(height: 28),
          Text(
            'طلبيتك فارغة',
            style: mainTextStyle.copyWith(
              fontSize: 20,
              color: colors.textPrimary,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'أضف كتباً إلى طلبيتك لتبدأ رحلة قراءة جديدة',
            textAlign: TextAlign.center,
            style: smallTextStyle.copyWith(
              fontSize: 13,
              color: colors.textGrey,
            ),
          ),
          const SizedBox(height: 24),
          SizedBox(
            width: 200,
            child: GradientButton(
              text: 'تصفح الكتب',
              onPressed: () => Navigator.pop(context),
            ),
          ),
        ],
      ),
    );
  }
}

/// محتوى الطلبية: الكتب + العنوان + الدفع + الملاحظات + الإجمالي + زر الإرسال
class _CartBody extends StatefulWidget {
  const _CartBody({required this.state});

  final CartState state;

  @override
  State<_CartBody> createState() => _CartBodyState();
}

class _CartBodyState extends State<_CartBody> {
  final _addressController = TextEditingController();
  final _notesController = TextEditingController();

  @override
  void dispose() {
    _addressController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _pickReturnDate(CartItem item) async {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final picked = await showDatePicker(
      context: context,
      initialDate: item.returnDate ?? today.add(const Duration(days: 7)),
      // الباك بيقبل تاريخ بعد اليوم بس
      firstDate: today.add(const Duration(days: 1)),
      lastDate: today.add(const Duration(days: 365)),
    );
    if (picked != null && mounted) {
      context.read<CartCubit>().setReturnDate(item.book.id, picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final cubit = context.read<CartCubit>();
    final state = widget.state;

    return Column(
      children: [
        Expanded(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 16),
            children: [
              for (final item in state.items) ...[
                CartBookCard(
                  item: item,
                  onRemove: () => cubit.removeBook(item.book.id),
                  onPickDate: () => _pickReturnDate(item),
                ),
                const SizedBox(height: 12),
              ],
              const SizedBox(height: 8),
              Text('العنوان',
                  style: smallTextStyle.copyWith(
                      fontSize: 14, fontWeight: FontWeight.w700,
                      color: colors.textPrimary)),
              const SizedBox(height: 8),
              _Field(
                controller: _addressController,
                hint: 'دمشق، المزة، شارع الجلاء',
              ),
              const SizedBox(height: 16),
              Text('معلومات الدفع',
                  style: smallTextStyle.copyWith(
                      fontSize: 14, fontWeight: FontWeight.w700,
                      color: colors.textPrimary)),
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: colors.card,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: colors.border),
                ),
                child: Row(
                  children: [
                    Icon(Icons.credit_card_outlined, color: colors.primary),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('الدفع عند الاستلام',
                              style: smallTextStyle.copyWith(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w700,
                                  color: colors.textPrimary)),
                          Text('نقداً أو عن طريق بطاقة الدفع',
                              style: smallTextStyle.copyWith(
                                  fontSize: 12, color: colors.textGrey)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Text('ملاحظات',
                  style: smallTextStyle.copyWith(
                      fontSize: 14, fontWeight: FontWeight.w700,
                      color: colors.textPrimary)),
              const SizedBox(height: 8),
              _Field(
                controller: _notesController,
                hint: 'أضف أي ملاحظة للمكتبة (اختياري)',
                maxLines: 2,
              ),
            ],
          ),
        ),
        // الإجمالي + زر الإرسال
        Container(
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
          child: SafeArea(
            top: false,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    Text('عدد الكتب ${state.count}',
                        style: smallTextStyle.copyWith(
                            color: colors.textGrey)),
                    const Spacer(),
                    Text('الإجمالي ${formatPrice(state.total)}',
                        style: smallTextStyle.copyWith(
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                            color: colors.textPrimary)),
                  ],
                ),
                const SizedBox(height: 12),
                GradientButton(
                  text: 'إرسال الطلب',
                  isLoading: state.isSubmitting,
                  onPressed: () => cubit.submitOrder(
                    address: _addressController.text.trim(),
                    notes: _notesController.text.trim(),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

/// حقل نص بسيط بنفس ستايل التطبيق
class _Field extends StatelessWidget {
  const _Field({required this.controller, required this.hint, this.maxLines = 1});

  final TextEditingController controller;
  final String hint;
  final int maxLines;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    return TextField(
      controller: controller,
      maxLines: maxLines,
      style: smallTextStyle.copyWith(fontSize: 14, color: colors.textPrimary),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: smallTextStyle.copyWith(fontSize: 13, color: colors.textGrey),
        filled: true,
        fillColor: colors.card,
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: colors.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: colors.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: colors.primary),
        ),
      ),
    );
  }
}
