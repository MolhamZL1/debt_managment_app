import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../../../settings/domain/entities/app_currency.dart';
import '../entities/client_statement_entity.dart';
import '../entities/report_date_range.dart';
import '../entities/report_format.dart';
import '../entities/shop_summary_entity.dart';

/// Context needed to generate localized, properly formatted report files.
class ReportExportContext {
  const ReportExportContext({
    required this.languageCode,
    required this.currency,
  });

  final String languageCode;
  final AppCurrency currency;
}

/// Repository contract for fetching report data and generating PDF/Excel files.
abstract class ReportsRepo {
  Future<Either<Failure, ClientStatementEntity>> getClientStatement({
    required int clientId,
    required ReportDateRange dateRange,
  });

  Future<Either<Failure, ShopSummaryEntity>> getShopSummary({
    ReportDateRange dateRange = const ReportDateRange.allTime(),
  });

  Future<Either<Failure, String>> exportClientStatement({
    required ClientStatementEntity statement,
    required ReportDateRange dateRange,
    required ReportFormat format,
    required ReportExportContext exportContext,
  });

  Future<Either<Failure, String>> exportShopSummary({
    required ShopSummaryEntity summary,
    required ReportFormat format,
    required ReportExportContext exportContext,
  });
}
