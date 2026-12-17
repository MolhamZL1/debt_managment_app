import 'dart:ui';

import 'package:debt_managment_app/features/reports/data/model/client_statement_model.dart';
import 'package:debt_managment_app/features/reports/data/model/shop_summary_model.dart';
import 'package:debt_managment_app/features/reports/data/services/excel_shop_summary_generator.dart';
import 'package:debt_managment_app/features/reports/data/services/excel_statement_generator.dart';
import 'package:debt_managment_app/features/reports/data/services/pdf_shop_summary_generator.dart';
import 'package:debt_managment_app/features/reports/data/services/pdf_statement_generator.dart';
import 'package:debt_managment_app/features/reports/data/services/report_formatting_helpers.dart';
import 'package:debt_managment_app/features/reports/domain/entities/report_date_range.dart';
import 'package:debt_managment_app/features/reports/domain/repo/reports_repo.dart';
import 'package:debt_managment_app/features/settings/domain/entities/app_currency.dart';
import 'package:debt_managment_app/generated/l10n.dart';
import 'package:excel/excel.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('ClientStatementModel computes running balances and filters dates', () {
    final clientRow = {
      'id': 1,
      'name': 'أحمد علي',
      'phone': '',
      'address': null,
    };
    final ledgerRows = [
      {
        'id': 1,
        'amount': 500,
        'description': 'بضاعة قديمة',
        'date': '2026-01-10 10:00:00',
        'type': 'debt',
      },
      {
        'id': 2,
        'amount': 200,
        'description': 'دفعة أولى',
        'date': '2026-02-05 12:00:00',
        'type': 'payment',
      },
      {
        'id': 3,
        'amount': 150,
        'description': 'فاتورة جديدة',
        'date': '2026-02-15 14:30:00',
        'type': 'debt',
      },
    ];

    final all = ClientStatementModel.fromDatabaseRows(
      clientRow: clientRow,
      ledgerRows: ledgerRows,
      dateRange: const ReportDateRange.allTime(),
    );
    expect(all.phoneNumber, isNull);
    expect(all.address, isNull);
    expect(all.totalDebts, 650);
    expect(all.totalPayments, 200);
    expect(all.netBalance, 450);
    expect(all.transactions.map((t) => t.runningBalance).toList(), [
      500.0,
      300.0,
      450.0,
    ]);

    final febOnly = ClientStatementModel.fromDatabaseRows(
      clientRow: clientRow,
      ledgerRows: ledgerRows,
      dateRange: ReportDateRange.custom(
        DateTime(2026, 2, 1),
        DateTime(2026, 2, 28),
      ),
    );
    expect(febOnly.transactions.length, 2);
    expect(febOnly.totalDebts, 150);
    expect(febOnly.totalPayments, 200);
    expect(febOnly.netBalance, 450);
  });

  test('PDF & Excel generators produce valid files in Arabic RTL and English LTR', () async {
    final statement = ClientStatementModel.fromDatabaseRows(
      clientRow: {'id': 2, 'name': 'Khaled / Store', 'phone': null, 'address': 'Damascus'},
      ledgerRows: [
        {
          'id': 1,
          'amount': 1000,
          'description': 'Initial invoice',
          'date': '2026-12-01 09:00:00',
          'type': 'debt',
        },
        {
          'id': 2,
          'amount': 400,
          'description': null,
          'date': '2026-12-10 15:00:00',
          'type': 'payment',
        },
      ],
      dateRange: const ReportDateRange.allTime(),
    );

    final summary = ShopSummaryModel.fromDatabaseRows(
      [
        {
          'id': 2,
          'name': 'Khaled / Store',
          'phone': null,
          'address': 'Damascus',
          'total_debts': 1000,
          'total_payments': 400,
          'balance': 600,
          'last_transaction_date': '2026-12-10 15:00:00',
        },
      ],
      transactionRows: [
        {'client_id': 2, 'amount': 500, 'date': '2026-11-15 10:00:00', 'type': 'debt'},
        {'client_id': 2, 'amount': 500, 'date': '2026-12-01 09:00:00', 'type': 'debt'},
        {'client_id': 2, 'amount': 400, 'date': '2026-12-10 15:00:00', 'type': 'payment'},
      ],
      dateRange: ReportDateRange.custom(DateTime(2026, 12, 1), DateTime(2026, 12, 17)),
    );
    expect(summary.totalDebts, 500);
    expect(summary.totalPayments, 400);
    expect(summary.netPeriodMovement, 100);
    expect(summary.netReceivables, 600);

    for (final lang in ['ar', 'en']) {
      final l10n = await S.load(Locale(lang));
      final ctx = ReportExportContext(
        languageCode: lang,
        currency: AppCurrency.usd,
      );

      final pdfStatement = await const PdfStatementGenerator().generate(
        statement: statement,
        dateRange: const ReportDateRange.allTime(),
        exportContext: ctx,
        l10n: l10n,
      );
      expect(String.fromCharCodes(pdfStatement.take(5)), '%PDF-');

      final pdfSummary = await const PdfShopSummaryGenerator().generate(
        summary: summary,
        exportContext: ctx,
        l10n: l10n,
      );
      expect(String.fromCharCodes(pdfSummary.take(5)), '%PDF-');

      final xlsxStatementBytes = await const ExcelStatementGenerator().generate(
        statement: statement,
        dateRange: const ReportDateRange.allTime(),
        exportContext: ctx,
        l10n: l10n,
      );
      final decodedStatement = Excel.decodeBytes(xlsxStatementBytes);
      expect(decodedStatement.sheets['Statement']!.isRTL, lang == 'ar');

      final xlsxSummaryBytes = await const ExcelShopSummaryGenerator().generate(
        summary: summary,
        exportContext: ctx,
        l10n: l10n,
      );
      final decodedSummary = Excel.decodeBytes(xlsxSummaryBytes);
      expect(decodedSummary.sheets['Summary']!.isRTL, lang == 'ar');
    }

    expect(
      ReportFormattingHelpers.sanitizeFileSegment('Khaled / Store:*?'),
      'Khaled_Store',
    );
  });
}
