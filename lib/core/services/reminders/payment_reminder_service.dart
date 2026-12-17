import 'dart:ui';

import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../features/reports/data/services/report_formatting_helpers.dart';
import '../../../features/settings/domain/entities/app_currency.dart';
import '../../../generated/l10n.dart';
import '../local_database/queries/local_client_balance_queries.dart';
import 'payment_reminder_status.dart';

/// Fetches live debt balances and launches WhatsApp or native Share reminders.
class PaymentReminderService {
  PaymentReminderService({
    required LocalClientBalanceQueries balanceQueries,
    Future<bool> Function(Uri uri)? urlLauncher,
    Future<void> Function(String text)? textSharer,
  }) : _balanceQueries = balanceQueries,
       _urlLauncher = urlLauncher ?? _defaultLaunch,
       _textSharer = textSharer ?? _defaultShare;

  final LocalClientBalanceQueries _balanceQueries;
  final Future<bool> Function(Uri uri) _urlLauncher;
  final Future<void> Function(String text) _textSharer;

  static Future<bool> _defaultLaunch(Uri uri) =>
      launchUrl(uri, mode: LaunchMode.externalApplication);

  static Future<void> _defaultShare(String text) => Share.share(text);

  Future<PaymentReminderStatus> sendReminder({
    required int clientId,
    required AppCurrency currency,
    required String languageCode,
    String? fallbackName,
  }) async {
    try {
      final row = await _balanceQueries.get(clientId);
      final remaining = (row['remaining'] as num?)?.toDouble() ?? 0.0;
      if (remaining <= 0) {
        return PaymentReminderStatus.alreadySettled;
      }

      final name = (row['name'] as String?)?.trim();
      final clientName =
          (name != null && name.isNotEmpty) ? name : (fallbackName ?? '');
      final l10n = await S.load(Locale(languageCode));
      final formattedAmount = ReportFormattingHelpers.formatMoney(
        remaining,
        currency,
      );
      final message = l10n.paymentReminderMessage(
        clientName,
        l10n.appName,
        formattedAmount,
      );

      final rawPhone = (row['phone'] as String?)?.trim() ?? '';
      final cleanPhone = rawPhone.replaceAll(RegExp(r'[^\d+]'), '');
      if (cleanPhone.isNotEmpty) {
        final uri = Uri.parse(
          'https://wa.me/$cleanPhone?text=${Uri.encodeComponent(message)}',
        );
        try {
          if (await _urlLauncher(uri)) {
            return PaymentReminderStatus.sent;
          }
        } catch (_) {
          // Fall back cleanly to the native OS Share Sheet.
        }
      }

      await _textSharer(message);
      return PaymentReminderStatus.sent;
    } catch (_) {
      return PaymentReminderStatus.failed;
    }
  }
}
