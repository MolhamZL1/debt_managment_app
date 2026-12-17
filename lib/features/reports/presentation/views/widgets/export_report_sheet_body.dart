import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../generated/l10n.dart';
import '../../../../settings/presentation/cubits/currency/currency_cubit.dart';
import '../../../domain/entities/report_date_range.dart';
import '../../../domain/entities/report_format.dart';
import '../../../domain/repo/reports_repo.dart';
import '../../cubits/export_report/export_report_cubit.dart';
import 'export_actions_section.dart';
import 'export_date_range_selector.dart';
import 'export_format_selector.dart';
import 'export_report_state_listener.dart';
import 'export_sheet_header.dart';

/// Interactive body of the report export bottom sheet.
class ExportReportSheetBody extends StatefulWidget {
  const ExportReportSheetBody({
    super.key,
    required this.parentContext,
    this.clientId,
    this.clientName,
    this.clientPhone,
  });

  final BuildContext parentContext;
  final int? clientId;
  final String? clientName;
  final String? clientPhone;

  @override
  State<ExportReportSheetBody> createState() => _ExportReportSheetBodyState();
}

class _ExportReportSheetBodyState extends State<ExportReportSheetBody> {
  ReportFormat _format = ReportFormat.pdf;
  ReportDateRange _dateRange = const ReportDateRange.allTime();

  bool get _isClient => widget.clientId != null;
  bool get _hasPhone => widget.clientPhone?.trim().isNotEmpty ?? false;

  @override
  Widget build(BuildContext context) {
    final l10n = S.of(context);
    final labelStyle = Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800);

    return BlocConsumer<ExportReportCubit, ExportReportState>(
      listener: (sheetCtx, state) => handleExportReportState(
        sheetContext: sheetCtx,
        parentContext: widget.parentContext,
        state: state,
        l10n: l10n,
      ),
      builder: (sheetCtx, state) {
        final loadingAction = state is ExportReportLoading ? state.action : null;
        final isBusy = loadingAction != null;
        return SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ExportSheetHeader(
                  title: _isClient ? l10n.exportStatement : l10n.shopSummaryReport,
                  subtitle: widget.clientName,
                ),
                const SizedBox(height: 18),
                Text(l10n.reportFormat, style: labelStyle),
                const SizedBox(height: 8),
                ExportFormatSelector(selected: _format, enabled: !isBusy, onChanged: (v) => setState(() => _format = v)),
                if (_isClient) ...[
                  const SizedBox(height: 18),
                  Text(l10n.dateRange, style: labelStyle),
                  const SizedBox(height: 8),
                  ExportDateRangeSelector(selectedRange: _dateRange, enabled: !isBusy, onChanged: (r) => setState(() => _dateRange = r)),
                ],
                const SizedBox(height: 22),
                ExportActionsSection(
                  activeLoadingAction: loadingAction,
                  hasValidPhone: _isClient && _hasPhone,
                  onAction: (action) => sheetCtx.read<ExportReportCubit>().export(
                    action: action,
                    format: _format,
                    dateRange: _dateRange,
                    exportContext: ReportExportContext(
                      languageCode: Localizations.localeOf(sheetCtx).languageCode,
                      currency: sheetCtx.read<CurrencyCubit>().state,
                    ),
                    clientId: widget.clientId,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
