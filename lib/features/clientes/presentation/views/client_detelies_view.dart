import 'package:debt_managment_app/features/clientes/domain/repo/clientes_repo.dart';
import 'package:debt_managment_app/features/clientes/presentation/cubits/delete%20client/delete_client_cubit.dart';
import 'package:debt_managment_app/features/clientes/presentation/cubits/fetch%20client/fetch_client_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/services/di/get_it_service.dart';
import 'widgets/client_details_scaffold.dart';

class ClientDeteliesView extends StatelessWidget {
  const ClientDeteliesView({
    super.key,
    required this.clinetId,
    required this.name,
  });

  static const routename = "clientDetelies";
  final int clinetId;
  final String name;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create:
              (_) =>
                  FetchClientCubit(getIt.get<ClientesRepo>())
                    ..fetchClient(clinetId),
        ),
        BlocProvider(
          create: (_) => DeleteClientCubit(getIt.get<ClientesRepo>()),
        ),
      ],
      child: ClientDetailsScaffold(clientId: clinetId, name: name),
    );
  }
}
