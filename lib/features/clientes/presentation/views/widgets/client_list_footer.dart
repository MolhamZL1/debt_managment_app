import 'package:flutter/material.dart';

import '../../../../../generated/l10n.dart';

/// Shared pagination footer showing a loading indicator or retry button.
class ClientListFooter extends StatelessWidget {
  const ClientListFooter({
    super.key,
    required this.isLoadingMore,
    required this.isLoadMoreError,
    required this.onRetry,
  });

  final bool isLoadingMore;
  final bool isLoadMoreError;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    if (isLoadingMore) {
      return const Padding(
        padding: EdgeInsets.symmetric(vertical: 12),
        child: Center(child: CircularProgressIndicator()),
      );
    }
    if (isLoadMoreError) {
      return Center(
        child: TextButton(
          onPressed: onRetry,
          child: Text(S.of(context).retry),
        ),
      );
    }
    return const SizedBox.shrink();
  }
}
