import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/resources/colors_and_styles.dart';
import '../../../../core/widget/gradient_button.dart';
import '../../../home/presentation/utils/price_formatter.dart';
import '../../domain/entities/cart_item.dart';
import '../bloc/cart_cubit.dart';
import '../bloc/cart_states.dart';
import 'cart_book_card.dart';
import 'field.dart';

class CartBody extends StatefulWidget {
  const CartBody({required this.state});

  final CartState state;

  @override
  State<CartBody> createState() => _CartBodyState();
}

class _CartBodyState extends State<CartBody> {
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
              Field(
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
              Field(
                controller: _notesController,
                hint: 'أضف أي ملاحظة للمكتبة (اختياري)',
                maxLines: 2,
              ),
            ],
          ),
        ),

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