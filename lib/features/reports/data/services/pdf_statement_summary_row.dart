import 'package:pdf/widgets.dart' as pw;

import '../../../../generated/l10n.dart';
import '../../../settings/domain/entities/app_currency.dart';
import '../../domain/entities/client_statement_entity.dart';
import 'pdf_palette.dart';
import 'pdf_summary_tile.dart';
import 'report_formatting_helpers.dart';

/// Builds the 3 KPI summary tiles for a customer PDF account statement.
pw.Widget buildPdfStatementSummaryRow(
  ClientStatementEntity statement,
  AppCurrency currency,
  S l10n,
) {
  final hasDebt = statement.netBalance > 0;
  final balanceColor = hasDebt ? PdfPalette.debtRed : PdfPalette.paymentGreen;
  final highlightBg = hasDebt ? PdfPalette.debtHighlightBg : PdfPalette.highlightBg;

  return pw.Row(
    children: [
      buildPdfSummaryTile(
        label: l10n.totalDebtsLabel,
        value: ReportFormattingHelpers.formatMoney(statement.totalDebts, currency),
        accent: PdfPalette.debtRed,
      ),
      pw.SizedBox(width: 8),
      buildPdfSummaryTile(
        label: l10n.totalPaymentsLabel,
        value: ReportFormattingHelpers.formatMoney(statement.totalPayments, currency),
        accent: PdfPalette.paymentGreen,
      ),
      pw.SizedBox(width: 8),
      buildPdfSummaryTile(
        label: l10n.netBalanceLabel,
        value: ReportFormattingHelpers.formatMoney(statement.netBalance, currency),
        accent: balanceColor,
        highlighted: true,
        highlightBg: highlightBg,
      ),
    ],
  );
}
