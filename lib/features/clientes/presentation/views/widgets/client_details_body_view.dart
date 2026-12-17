import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/widgets/CustomErrorMessage.dart';
import '../../../../../core/widgets/CustomLoading.dart';
import '../../cubits/fetch client/fetch_client_cubit.dart';
import 'Client_Detelies_View_Body.dart';

/// Displays loading/error/content states and a deleting overlay for a client.
class ClientDetailsBodyView extends StatelessWidget {
  const ClientDetailsBodyView({
    super.key,
    required this.clientId,
    required this.isDeleting,
  });

  final int clientId;
  final bool isDeleting;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        AbsorbPointer(
          absorbing: isDeleting,
          child: BlocBuilder<FetchClientCubit, FetchClientState>(
            builder: (context, state) {
              if (state is FetchClientLoading) return CustomLoading();
              if (state is FetchClientError) {
                return CustomErrorMessage(
                  message: state.message,
                  onReload:
                      () => context.read<FetchClientCubit>().fetchClient(
                        clientId,
                      ),
                );
              }
              if (state is FetchClientSuccess) {
                return ClientDeteliesViewBody(clientEntity: state.clientEntity);
              }
              return const SizedBox();
            },
          ),
        ),
        if (isDeleting)
          const Positioned.fill(
            child: ColoredBox(
              color: Colors.black26,
              child: Center(child: CircularProgressIndicator()),
            ),
          ),
      ],
    );
  }
}
