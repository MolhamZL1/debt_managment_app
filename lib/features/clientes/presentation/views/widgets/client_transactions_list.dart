import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/entities/debt_entity.dart';
import '../../../../../core/widgets/CustomEmptyDataMessageCustomEmptyDataMessage.dart';
import '../../../../../core/widgets/CustomErrorMessage.dart';
import '../../../../../core/widgets/CustomLoading.dart';
import '../../../../../generated/l10n.dart';
import '../../cubits/fetch transaction client/fetch_transaction_client_cubit.dart';
import 'Debt_Item_Card.dart';
import 'client_list_footer.dart';
import 'payment_item_card.dart';

/// Paginated list of a client's combined debt and payment statement items.
class ClientTransactionsList extends StatelessWidget {
  const ClientTransactionsList({
    super.key,
    required this.clientId,
    required this.onScroll,
  });

  final int clientId;
  final bool Function(ScrollNotification, BuildContext) onScroll;

  @override
  Widget build(BuildContext context) {
    final l10n = S.of(context);
    return BlocBuilder<FetchTransactionClientCubit, FetchTransactionClientState>(
      builder: (context, state) {
        if (state is FetchTransactionClientLoading) return CustomLoading();
        if (state is FetchTransactionClientError) {
          return CustomErrorMessage(
            message: state.errMessage,
            onReload:
                () => context
                    .read<FetchTransactionClientCubit>()
                    .fetchTransactionClient(clientId),
          );
        }
        if (state is! FetchTransactionClientDataState) return const SizedBox();
        if (state.transactions.isEmpty) {
          return CustomEmptyDataMessage(message: l10n.noClientTransactions);
        }

        final showFooter =
            state is FetchTransactionClientLoadingMore ||
            state is FetchTransactionClientLoadMoreError;

        return NotificationListener<ScrollNotification>(
          onNotification: (n) => onScroll(n, context),
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(vertical: 4),
            itemCount: state.transactions.length + (showFooter ? 1 : 0),
            itemBuilder: (context, index) {
              if (index < state.transactions.length) {
                final tx = state.transactions[index];
                return tx is DebtEntity
                    ? DebtItemCard(debtEntity: tx, onDelete: () {}, onEdit: () {})
                    : PaymentItemCard(paymentEntity: tx);
              }
              return ClientListFooter(
                isLoadingMore: state is FetchTransactionClientLoadingMore,
                isLoadMoreError: state is FetchTransactionClientLoadMoreError,
                onRetry:
                    () =>
                        context
                            .read<FetchTransactionClientCubit>()
                            .fetchMoreTransactionClient(),
              );
            },
          ),
        );
      },
    );
  }
}
