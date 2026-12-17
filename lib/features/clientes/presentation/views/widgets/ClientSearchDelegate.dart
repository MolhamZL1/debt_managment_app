import 'dart:async';

import 'package:flutter/material.dart';

import '../../../../../generated/l10n.dart';
import '../../cubits/search/search_cubit.dart';
import 'client_search_results_list.dart';

class ClientSearchDelegate extends SearchDelegate {
  ClientSearchDelegate({required this.cubit});
  final SearchCubit cubit;

  Timer? _debounce;
  String _lastQueried = '';

  @override
  String get searchFieldLabel => S.current.searchByName;

  @override
  InputDecorationTheme? get searchFieldDecorationTheme => InputDecorationTheme(
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      borderSide: BorderSide.none,
    ),
    filled: true,
    fillColor: Colors.grey[200],
    contentPadding: const EdgeInsets.symmetric(vertical: 0, horizontal: 16),
  );

  @override
  List<Widget>? buildActions(BuildContext context) {
    return [
      if (query.isNotEmpty)
        IconButton(
          icon: const Icon(Icons.clear),
          onPressed: () {
            query = '';
            _cancelDebounce();
            showSuggestions(context);
          },
        ),
    ];
  }

  @override
  Widget? buildLeading(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.arrow_back),
      onPressed: () {
        _cancelDebounce();
        close(context, null);
      },
    );
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    _triggerSearchLive();
    return ClientSearchResultsList(
      cubit: cubit,
      onPick: (c) => close(context, c),
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    _triggerSearchLive(force: true);
    return ClientSearchResultsList(
      cubit: cubit,
      onPick: (c) => close(context, c),
    );
  }

  void _triggerSearchLive({bool force = false}) {
    final q = query.trim();
    if (!force && q == _lastQueried) return;

    _cancelDebounce();
    _debounce = Timer(const Duration(milliseconds: 250), () {
      _lastQueried = q;
      if (q.isNotEmpty) {
        cubit.fetchSearchDropDownData(q);
      }
    });
  }

  void _cancelDebounce() {
    _debounce?.cancel();
    _debounce = null;
  }
}
