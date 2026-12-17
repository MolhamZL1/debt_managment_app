import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/services/di/get_it_service.dart';
import '../../../domain/repo/reports_repo.dart';
import '../../cubits/export_report/export_report_cubit.dart';
import 'export_report_sheet_body.dart';

/// Opens the PDF/Excel export bottom sheet for a client or the full shop.
Future<void> showExportReportBottomSheet(
  BuildContext context, {
  int? clientId,
  String? clientName,
  String? clientPhone,
}) {
  return showModalBottomSheet<void>(
    context: context,
    showDragHandle: true,
    isScrollControlled: true,
    useSafeArea: true,
    builder:
        (_) => BlocProvider(
          create:
              (_) => ExportReportCubit(reportsRepo: getIt.get<ReportsRepo>()),
          child: ExportReportSheetBody(
            parentContext: context,
            clientId: clientId,
            clientName: clientName,
            clientPhone: clientPhone,
          ),
        ),
  );
}
