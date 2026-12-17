import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/widgets/CustomLoading.dart';
import '../../../../../generated/l10n.dart';
import '../../../../main/domain/entities/ClientSearchDropDownEntity.dart';
import '../../cubits/search/search_cubit.dart';

/// Displays live search results for [ClientSearchDelegate].
class ClientSearchResultsList extends StatelessWidget {
  const ClientSearchResultsList({
    super.key,
    required this.cubit,
    required this.onPick,
  });

  final SearchCubit cubit;
  final ValueChanged<ClientSearchDropDownEntity> onPick;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SearchCubit, SearchState>(
      bloc: cubit,
      builder: (context, state) {
        if (state is SearchLoading) return CustomLoading();
        if (state is SearchFailure) return Center(child: Text(state.message));
        if (state is SearchSuccess) {
          if (state.results.isEmpty) {
            return Center(child: Text(S.of(context).noClientWithName));
          }
          return ListView.separated(
            itemCount: state.results.length,
            separatorBuilder: (_, __) => const Divider(height: 1),
            itemBuilder: (context, i) {
              final c = state.results[i];
              return ListTile(
                leading: const CircleAvatar(child: Icon(Icons.person)),
                title: Text(c.name),
                onTap: () => onPick(c),
              );
            },
          );
        }
        return Center(child: Text(S.of(context).startSearchTyping));
      },
    );
  }
}
