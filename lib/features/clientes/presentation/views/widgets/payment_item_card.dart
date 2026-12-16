import 'package:debt_managment_app/core/entities/payment_entity.dart';
import 'package:debt_managment_app/core/utils/currency_formatter.dart';
import 'package:flutter/material.dart';
import '../../../../../core/theme/app_colors.dart';

class PaymentItemCard extends StatelessWidget {
  final PaymentEntity paymentEntity;

  const PaymentItemCard({super.key, required this.paymentEntity});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.success.withOpacity(0.14),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Text(
                      "${formatCurrency(context, paymentEntity.amount)} دفعة",
                      style: TextStyle(
                        color:
                            isDark ? AppColors.primaryLight : AppColors.primary,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Icon(
                        Icons.calendar_month_outlined,
                        size: 20,
                        color:
                            Theme.of(context).brightness == Brightness.light
                                ? Colors.grey.shade600
                                : Colors.grey.shade300,
                      ),
                      const SizedBox(width: 4),
                      Text(paymentEntity.date),
                    ],
                  ),
                  const SizedBox(height: 8),
                  paymentEntity.description == null
                      ? SizedBox()
                      : Text(paymentEntity.description!),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
