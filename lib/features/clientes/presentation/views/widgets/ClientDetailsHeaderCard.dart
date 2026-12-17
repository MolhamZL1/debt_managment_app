import 'package:flutter/material.dart';

import '../../../domain/entities/client_entity.dart';
import 'ClientStatus.dart';
import 'client_details_actions.dart';
import 'client_details_info_column.dart';
import 'send_payment_reminder_button.dart';

class ClientDetailsHeaderCard extends StatelessWidget {
  const ClientDetailsHeaderCard({super.key, required this.clientEntity});

  final ClientEntity clientEntity;

  @override
  Widget build(BuildContext context) {
    final phone = clientEntity.phoneNumber;
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: ClientDetailsInfoColumn(clientEntity: clientEntity),
                ),
                if (phone != null) ClientDetailsActions(phoneNumber: phone),
              ],
            ),
            const Divider(height: 40),
            ClientStatus(clientEntity: clientEntity),
            if (clientEntity.isOverdueDebt()) ...[
              const SizedBox(height: 14),
              SendPaymentReminderButton(
                clientId: clientEntity.id,
                clientName: clientEntity.name,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
