import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../features/settings/presentation/cubits/currency/currency_cubit.dart';
import '../../../generated/l10n.dart';
import '../../utils/custom_snack_bar.dart';
import '../di/get_it_service.dart';
import 'payment_reminder_service.dart';
import 'payment_reminder_status.dart';

/// Shared helper to resolve active currency/locale, invoke [PaymentReminderService],
/// and surface localized feedback if the client has already settled.
Future<PaymentReminderStatus> runPaymentReminderAction({
  required BuildContext context,
  required int clientId,
  String? clientName,
  PaymentReminderService? reminderService,
}) async {
  final l10n = S.of(context);
  final languageCode = Localizations.localeOf(context).languageCode;
  final currency = _resolveCurrency(context);
  final service =
      reminderService ??
      (getIt.isRegistered<PaymentReminderService>()
          ? getIt.get<PaymentReminderService>()
          : null);
  if (service == null) return PaymentReminderStatus.failed;

  final status = await service.sendReminder(
    clientId: clientId,
    currency: currency,
    languageCode: languageCode,
    fallbackName: clientName,
  );
  if (!context.mounted) return status;

  if (status == PaymentReminderStatus.alreadySettled) {
    customshowSnackBar(context, massege: l10n.clientAlreadySettled);
  } else if (status == PaymentReminderStatus.failed) {
    customshowSnackBar(context, massege: l10n.paymentReminderFailed);
  }
  return status;
}

AppCurrency _resolveCurrency(BuildContext context) {
  try {
    return context.read<CurrencyCubit>().state;
  } catch (_) {
    return AppCurrency.syp;
  }
}
