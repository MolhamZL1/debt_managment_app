import 'package:dartz/dartz.dart';
import 'package:debt_managment_app/core/errors/failures.dart';
import 'package:debt_managment_app/core/utils/backend_endpoints.dart';
import 'package:debt_managment_app/features/clientes/data/model/client_model.dart';
import 'package:debt_managment_app/features/clientes/domain/entities/client_entity.dart';
import 'package:debt_managment_app/features/clientes/domain/repo/clientes_repo.dart';

import '../../../../core/services/local_database/core/database_service.dart';
import 'client_repo_error_mapper.dart';

class ClientRepoImp implements ClientesRepo {
  final DatabaseService databaseService;

  ClientRepoImp({required this.databaseService});

  @override
  Future<Either<Failure, void>> addCliente({
    required String name,
    String? address,
    String? phone,
  }) => guardClientRepo(
    () => databaseService.addData(
      endpoint: BackendEndPoint.addClient,
      data: {"name": name, "address": address, "phone": phone},
    ),
  );

  @override
  Future<Either<Failure, void>> deleteCliente(int clienteId) => guardClientRepo(
    () => databaseService.deleteData(
      endpoint: BackendEndPoint.deleteClient,
      rowid: clienteId.toString(),
    ),
  );

  @override
  Future<Either<Failure, List<ClientEntity>>> getAllClientes({
    required String category,
    int page = 1,
  }) => guardClientRepo(() async {
    final data = await databaseService.getData(
      endpoint: BackendEndPoint.clientes,
      rowid: category,
      quary: {"page": page},
    );
    return List<ClientEntity>.from(
      data["result"].map((e) => ClientModel.fromJson(e).toEntity()),
    );
  });

  @override
  Future<Either<Failure, ClientEntity>> getCliente({
    required int clientId,
  }) => guardClientRepo(() async {
    final data = await databaseService.getData(
      endpoint: BackendEndPoint.clienteData,
      rowid: clientId.toString(),
    );
    return ClientModel.fromJson(data["result"]).toEntity();
  });

  @override
  Future<Either<Failure, void>> updateCliente({
    required int clienteId,
    String? phone,
    String? address,
  }) => guardClientRepo(
    () => databaseService.updateData(
      endpoint: BackendEndPoint.updateClient,
      rowid: clienteId.toString(),
      data: {"phone": phone, "address": address},
    ),
  );
}
