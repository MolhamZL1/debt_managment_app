import 'package:flutter/material.dart';

import '../../../../../generated/l10n.dart';
import '../../../domain/entities/client_entity.dart';

/// Displays phone number and address metadata for a client.
class ClientDetailsInfoColumn extends StatelessWidget {
  const ClientDetailsInfoColumn({super.key, required this.clientEntity});

  final ClientEntity clientEntity;

  @override
  Widget build(BuildContext context) {
    final l10n = S.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Icon(Icons.phone_outlined, size: 16),
            const SizedBox(width: 6),
            Flexible(
              child: Text(
                clientEntity.phoneNumber ?? l10n.unknown,
                textDirection: TextDirection.ltr,
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        Row(
          children: [
            const Icon(Icons.location_on_outlined, size: 16),
            const SizedBox(width: 6),
            Flexible(child: Text(clientEntity.address ?? l10n.unknown)),
          ],
        ),
      ],
    );
  }
}
