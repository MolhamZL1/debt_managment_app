import 'package:debt_managment_app/features/clientes/domain/repo/payment_client_repo.dart';
import 'package:debt_managment_app/features/clientes/presentation/cubits/fetch%20payment%20client/fetch_payments_clients_cubit.dart';
import 'package:debt_managment_app/features/clientes/presentation/views/widgets/payment_item_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/services/di/get_it_service.dart';
import '../../../../core/widgets/CustomEmptyDataMessageCustomEmptyDataMessage.dart';
import '../../../../core/widgets/CustomErrorMessage.dart';
import '../../../../core/widgets/CustomLoading.dart';
import '../../../../generated/l10n.dart';
import 'widgets/client_list_footer.dart';

class PaidClientsView extends StatefulWidget {
  const PaidClientsView({super.key, required this.clientId});
  final int clientId;

  @override
  State<PaidClientsView> createState() => _PaidClientsViewState();
}

class _PaidClientsViewState extends State<PaidClientsView>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  bool _onScroll(ScrollNotification notification, BuildContext context) {
    if (notification.metrics.pixels >=
        notification.metrics.maxScrollExtent - 200) {
      context.read<FetchPaymentsClientsCubit>().fetchMorePaymentsOfClient();
    }
    return false;
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final l10n = S.of(context);
    return BlocProvider(
      create:
          (_) =>
              FetchPaymentsClientsCubit(getIt.get<PaymentClientRepo>())
                ..fetchPaymentsOfClient(widget.clientId),
      child: BlocBuilder<FetchPaymentsClientsCubit, FetchPaymentsClientsState>(
        builder: (context, state) {
          if (state is FetchPaymentsClientsLoading) return CustomLoading();
          if (state is FetchPaymentsClientsError) {
            return CustomErrorMessage(
              message: state.errMessage,
              onReload:
                  () => context
                      .read<FetchPaymentsClientsCubit>()
                      .fetchPaymentsOfClient(widget.clientId),
            );
          }
          if (state is! FetchPaymentsClientsDataState) return const SizedBox();
          if (state.payments.isEmpty) {
            return CustomEmptyDataMessage(message: l10n.noRegisteredPayments);
          }

          final showFooter =
              state is FetchPaymentsClientsLoadingMore ||
              state is FetchPaymentsClientsLoadMoreError;

          return NotificationListener<ScrollNotification>(
            onNotification: (n) => _onScroll(n, context),
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(vertical: 8),
              itemCount: state.payments.length + (showFooter ? 1 : 0),
              itemBuilder: (context, index) {
                if (index < state.payments.length) {
                  return PaymentItemCard(paymentEntity: state.payments[index]);
                }
                return ClientListFooter(
                  isLoadingMore: state is FetchPaymentsClientsLoadingMore,
                  isLoadMoreError: state is FetchPaymentsClientsLoadMoreError,
                  onRetry:
                      () =>
                          context
                              .read<FetchPaymentsClientsCubit>()
                              .fetchMorePaymentsOfClient(),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
