import 'package:url_launcher/url_launcher.dart';

import '../../../../generated/l10n.dart';
import '../../domain/entities/client_statement_entity.dart';
import '../../domain/repo/reports_repo.dart';
import 'report_formatting_helpers.dart';

/// Opens WhatsApp pre-filled with a polite localized balance summary.
class WhatsappSummaryLauncher {
  const WhatsappSummaryLauncher();

  Future<bool> launch({
    required ClientStatementEntity statement,
    required ReportExportContext exportContext,
    required S l10n,
  }) async {
    final cleanPhone =
        statement.phoneNumber?.replaceAll(RegExp(r'[^\d+]'), '') ?? '';
    if (cleanPhone.isEmpty) return false;

    final currency = exportContext.currency;
    final message = l10n.whatsappStatementSummary(
      statement.clientName,
      ReportFormattingHelpers.formatMoney(statement.totalDebts, currency),
      ReportFormattingHelpers.formatMoney(statement.totalPayments, currency),
      ReportFormattingHelpers.formatMoney(statement.netBalance, currency),
    );
    final uri = Uri.parse(
      'https://wa.me/$cleanPhone?text=${Uri.encodeComponent(message)}',
    );
    return launchUrl(uri, mode: LaunchMode.externalApplication);
  }
}
