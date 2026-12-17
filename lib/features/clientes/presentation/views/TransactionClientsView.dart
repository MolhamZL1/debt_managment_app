import 'package:debt_managment_app/features/clientes/domain/repo/transaction_client_repo.dart';
import 'package:debt_managment_app/features/clientes/presentation/cubits/fetch%20transaction%20client/fetch_transaction_client_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/services/di/get_it_service.dart';
import 'widgets/client_export_statement_bar.dart';
import 'widgets/client_transactions_list.dart';

class TransactionClientsView extends StatefulWidget {
  const TransactionClientsView({
    super.key,
    required this.clientId,
    this.clientName,
    this.clientPhone,
  });

  final int clientId;
  final String? clientName;
  final String? clientPhone;

  @override
  State<TransactionClientsView> createState() => _TransactionClientsViewState();
}

class _TransactionClientsViewState extends State<TransactionClientsView>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  bool _onScroll(ScrollNotification notification, BuildContext context) {
    if (notification.metrics.pixels >=
        notification.metrics.maxScrollExtent - 200) {
      context.read<FetchTransactionClientCubit>().fetchMoreTransactionClient();
    }
    return false;
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return BlocProvider(
      create:
          (_) =>
              FetchTransactionClientCubit(getIt.get<TransactionClientRepo>())
                ..fetchTransactionClient(widget.clientId),
      child: Column(
        children: [
          ClientExportStatementBar(
            clientId: widget.clientId,
            clientName: widget.clientName,
            clientPhone: widget.clientPhone,
          ),
          Expanded(
            child: ClientTransactionsList(
              clientId: widget.clientId,
              onScroll: _onScroll,
            ),
          ),
        ],
      ),
    );
  }
}
