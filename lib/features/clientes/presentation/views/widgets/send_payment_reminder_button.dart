import 'package:flutter/material.dart';

import '../../../../../core/services/reminders/payment_reminder_service.dart';
import '../../../../../core/services/reminders/payment_reminder_status.dart';
import '../../../../../core/services/reminders/send_payment_reminder_action.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../generated/l10n.dart';

/// Prominent action button shown on Customer Details when a debt is overdue.
class SendPaymentReminderButton extends StatefulWidget {
  const SendPaymentReminderButton({
    super.key,
    required this.clientId,
    required this.clientName,
    this.reminderService,
  });

  final int clientId;
  final String clientName;
  final PaymentReminderService? reminderService;

  @override
  State<SendPaymentReminderButton> createState() =>
      _SendPaymentReminderButtonState();
}

class _SendPaymentReminderButtonState extends State<SendPaymentReminderButton> {
  bool _isSending = false;
  bool _isSettled = false;

  Future<void> _onTap() async {
    if (_isSending || _isSettled) return;
    setState(() => _isSending = true);
    try {
      final status = await runPaymentReminderAction(
        context: context,
        clientId: widget.clientId,
        clientName: widget.clientName,
        reminderService: widget.reminderService,
      );
      if (mounted && status == PaymentReminderStatus.alreadySettled) {
        setState(() => _isSettled = true);
      }
    } finally {
      if (mounted) setState(() => _isSending = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isSettled) return const SizedBox.shrink();
    final l10n = S.of(context);
    return SizedBox(
      width: double.infinity,
      child: OutlinedButton.icon(
        onPressed: _isSending ? null : _onTap,
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.error,
          side: BorderSide(color: AppColors.error.withOpacity(0.45)),
          padding: const EdgeInsets.symmetric(vertical: 11),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
        icon:
            _isSending
                ? const SizedBox(
                  width: 18,
                  height: 18,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
                : const Icon(Icons.notifications_active_outlined, size: 19),
        label: Text(l10n.sendPaymentReminder),
      ),
    );
  }
}
