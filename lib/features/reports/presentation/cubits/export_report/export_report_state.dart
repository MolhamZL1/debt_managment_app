part of 'export_report_cubit.dart';

enum ExportActionKind { share, open, save, whatsappSummary }

enum ExportMessageKind { saved, saveCanceled, openFailed }

@immutable
sealed class ExportReportState {}

final class ExportReportInitial extends ExportReportState {}

final class ExportReportLoading extends ExportReportState {
  ExportReportLoading(this.action);

  final ExportActionKind action;
}

final class ExportReportSuccess extends ExportReportState {
  ExportReportSuccess({required this.action, this.messageKind});

  final ExportActionKind action;
  final ExportMessageKind? messageKind;
}

final class ExportReportError extends ExportReportState {
  ExportReportError(this.message);

  final String message;
}
