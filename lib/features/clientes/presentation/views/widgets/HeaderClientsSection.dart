import 'package:debt_managment_app/features/clientes/presentation/cubits/fetch%20clients/fetch_clients_cubit.dart';
import 'package:debt_managment_app/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/widgets/category_list.dart';
import 'header_clients_search_row.dart';

class HeaderClientsSection extends StatelessWidget {
  const HeaderClientsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = S.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        color: Theme.of(context).scaffoldBackgroundColor,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        children: [
          const HeaderClientsSearchRow(),
          SizedBox(
            height: 52,
            child: CategoriesList(
              categories: [l10n.all, l10n.debt, l10n.late, l10n.clear],
              onCategorySelected: (selectedIndex) {
                const categories = ['all', 'debt', 'late', 'clear'];
                context.read<FetchClientsCubit>().fetchClients(
                  category: categories[selectedIndex],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
