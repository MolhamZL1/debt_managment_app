import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../../../../core/services/local_database/queries/local_report_queries.dart';
import '../../domain/entities/client_statement_entity.dart';
import '../../domain/entities/report_date_range.dart';
import '../../domain/entities/report_format.dart';
import '../../domain/entities/shop_summary_entity.dart';
import '../../domain/repo/reports_repo.dart';
import '../model/client_statement_model.dart';
import '../model/shop_summary_model.dart';
import '../services/report_export_runner.dart';

/// Local SQLite + PDF/Excel implementation of [ReportsRepo].
class ReportsRepoImp implements ReportsRepo {
  ReportsRepoImp({
    required LocalReportQueries reportQueries,
    ReportExportRunner? exportRunner,
  }) : _reportQueries = reportQueries,
       _exportRunner = exportRunner ?? const ReportExportRunner();

  final LocalReportQueries _reportQueries;
  final ReportExportRunner _exportRunner;

  @override
  Future<Either<Failure, ClientStatementEntity>> getClientStatement({
    required int clientId,
    required ReportDateRange dateRange,
  }) async {
    try {
      final clientRow = await _reportQueries.getClientInfo(clientId);
      final ledgerRows = await _reportQueries.getClientLedgerAsc(clientId);
      return Right(
        ClientStatementModel.fromDatabaseRows(clientRow: clientRow, ledgerRows: ledgerRows, dateRange: dateRange),
      );
    } catch (e) {
      return Left(ServerFailure(errMessage: e.toString()));
    }
  }

  @override
  Future<Either<Failure, ShopSummaryEntity>> getShopSummary({
    ReportDateRange dateRange = const ReportDateRange.allTime(),
  }) async {
    try {
      final rows = await _reportQueries.getAllClientsSummary();
      final txRows = dateRange.preset == ReportDatePreset.allTime ? const <Map<String, dynamic>>[] : await _reportQueries.getAllTransactions();
      return Right(ShopSummaryModel.fromDatabaseRows(rows, transactionRows: txRows, dateRange: dateRange));
    } catch (e) {
      return Left(ServerFailure(errMessage: e.toString()));
    }
  }

  @override
  Future<Either<Failure, String>> exportClientStatement({
    required ClientStatementEntity statement,
    required ReportDateRange dateRange,
    required ReportFormat format,
    required ReportExportContext exportContext,
  }) async {
    try {
      return Right(
        await _exportRunner.writeClientStatement(
          statement: statement,
          dateRange: dateRange,
          format: format,
          exportContext: exportContext,
        ),
      );
    } catch (e) {
      return Left(ServerFailure(errMessage: e.toString()));
    }
  }

  @override
  Future<Either<Failure, String>> exportShopSummary({
    required ShopSummaryEntity summary,
    required ReportFormat format,
    required ReportExportContext exportContext,
  }) async {
    try {
      return Right(
        await _exportRunner.writeShopSummary(
          summary: summary,
          format: format,
          exportContext: exportContext,
        ),
      );
    } catch (e) {
      return Left(ServerFailure(errMessage: e.toString()));
    }
  }
}
