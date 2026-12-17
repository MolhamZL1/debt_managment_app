import 'package:flutter/material.dart';

import '../../../../../generated/l10n.dart';
import '../../../domain/entities/client_entity.dart';
import '../DebtsClientView.dart';
import '../PaidClientsView.dart';
import '../TransactionClientsView.dart';
import 'ClientDetailsHeaderCard.dart';
import 'client_sliver_tab_bar_delegate.dart';

class ClientDeteliesViewBody extends StatelessWidget {
  const ClientDeteliesViewBody({super.key, required this.clientEntity});

  final ClientEntity clientEntity;

  @override
  Widget build(BuildContext context) {
    final l10n = S.of(context);
    return DefaultTabController(
      length: 3,
      child: NestedScrollView(
        headerSliverBuilder:
            (context, _) => [
              SliverToBoxAdapter(
                child: ClientDetailsHeaderCard(clientEntity: clientEntity),
              ),
              SliverPersistentHeader(
                pinned: true,
                delegate: ClientSliverTabBarDelegate(
                  TabBar(
                    tabs: [
                      Tab(text: l10n.accountStatement),
                      Tab(text: l10n.debts),
                      Tab(text: l10n.payments),
                    ],
                  ),
                ),
              ),
            ],
        body: TabBarView(
          children: [
            TransactionClientsView(
              clientId: clientEntity.id,
              clientName: clientEntity.name,
              clientPhone: clientEntity.phoneNumber,
            ),
            DebtsClientView(clientId: clientEntity.id),
            PaidClientsView(clientId: clientEntity.id),
          ],
        ),
      ),
    );
  }
}
