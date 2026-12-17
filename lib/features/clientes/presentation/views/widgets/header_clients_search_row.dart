import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/theme/app_colors.dart';
import '../../../../../generated/l10n.dart';
import '../../../../main/domain/entities/ClientSearchDropDownEntity.dart';
import '../../../../reports/presentation/views/widgets/export_report_bottom_sheet.dart';
import '../../cubits/fetch clients/fetch_clients_cubit.dart';
import '../../cubits/search/search_cubit.dart';
import '../client_detelies_view.dart';
import 'ClientSearchDelegate.dart';

/// Top search field and shop-summary report button on the Clients screen.
class HeaderClientsSearchRow extends StatelessWidget {
  const HeaderClientsSearchRow({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = S.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              readOnly: true,
              onTap: () => _openSearch(context),
              decoration: InputDecoration(
                hintText: l10n.searchClientsHint,
                prefixIcon: const Icon(Icons.search),
              ),
            ),
          ),
          const SizedBox(width: 8),
          IconButton.filledTonal(
            tooltip: l10n.shopSummaryReport,
            onPressed: () => showExportReportBottomSheet(context),
            style: IconButton.styleFrom(
              backgroundColor: AppColors.primary.withOpacity(0.12),
              foregroundColor:
                  isDark ? AppColors.primaryLight : AppColors.primary,
              minimumSize: const Size(48, 48),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            icon: const Icon(Icons.assessment_outlined),
          ),
        ],
      ),
    );
  }

  Future<void> _openSearch(BuildContext context) async {
    final result = await showSearch(
      context: context,
      delegate: ClientSearchDelegate(cubit: context.read<SearchCubit>()),
    );
    if (result is! ClientSearchDropDownEntity || !context.mounted) return;
    final updated = await Navigator.pushNamed(
      context,
      ClientDeteliesView.routename,
      arguments: {'id': result.id, 'name': result.name},
    );
    if (updated == true && context.mounted) {
      final cubit = context.read<FetchClientsCubit>();
      cubit.fetchClients(category: cubit.currentCategory);
    }
  }
}
