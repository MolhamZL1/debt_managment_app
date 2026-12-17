import 'package:flutter/material.dart';

import '../../../../../core/services/reminders/payment_reminder_service.dart';
import '../../../../../core/services/reminders/payment_reminder_status.dart';
import '../../../../../core/services/reminders/send_payment_reminder_action.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../generated/l10n.dart';

/// Compact action button on overdue notification cards to remind the customer.
class NotificationReminderButton extends StatefulWidget {
  const NotificationReminderButton({
    super.key,
    required this.clientId,
    this.clientName,
    this.reminderService,
  });

  final int clientId;
  final String? clientName;
  final PaymentReminderService? reminderService;

  @override
  State<NotificationReminderButton> createState() =>
      _NotificationReminderButtonState();
}

class _NotificationReminderButtonState
    extends State<NotificationReminderButton> {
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
    return TextButton.icon(
      onPressed: _isSending ? null : _onTap,
      style: TextButton.styleFrom(
        foregroundColor: AppColors.error,
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        minimumSize: Size.zero,
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        backgroundColor: AppColors.error.withOpacity(0.08),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
      icon:
          _isSending
              ? const SizedBox(
                width: 14,
                height: 14,
                child: CircularProgressIndicator(strokeWidth: 2),
              )
              : const Icon(Icons.notifications_active_outlined, size: 16),
      label: Text(
        l10n.sendPaymentReminder,
        style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
      ),
    );
  }
}
