import 'package:dartz/dartz.dart';
import 'package:debt_managment_app/core/entities/debt_entity.dart';
import 'package:debt_managment_app/core/errors/failures.dart';
import 'package:debt_managment_app/core/models/debt_model.dart';
import 'package:debt_managment_app/core/services/local_database/core/database_service.dart';
import 'package:debt_managment_app/core/utils/backend_endpoints.dart';

import '../../domain/repo/debt_client_repo.dart';
import 'client_repo_error_mapper.dart';

class DebtClientRepoImp implements DebtClientRepo {
  final DatabaseService databaseService;

  DebtClientRepoImp({required this.databaseService});

  @override
  Future<Either<Failure, void>> addDebtToClient(
    int clientId,
    double amount,
    String? description,
  ) => guardClientRepo(
    () => databaseService.addData(
      endpoint: BackendEndPoint.addDebt,
      data: {
        "client_id": clientId,
        "amount": amount,
        "description": description,
      },
    ),
  );

  @override
  Future<Either<Failure, void>> deleteDebtFromClient(int debtId) =>
      guardClientRepo(
        () => databaseService.deleteData(
          endpoint: BackendEndPoint.deleteDebt,
          rowid: debtId.toString(),
        ),
      );

  @override
  Future<Either<Failure, List<DebtEntity>>> getAllDebtsOfClient(
    int clientId, {
    int page = 1,
  }) => guardClientRepo(() async {
    final data = await databaseService.getData(
      endpoint: BackendEndPoint.debtsClient,
      rowid: clientId.toString(),
      quary: {"page": page},
    );
    return List<DebtEntity>.from(
      data["result"]["data"].map((e) => DebtModel.fromJson(e).toEntity()),
    );
  });

  @override
  Future<Either<Failure, void>> updateDebtFromClient(
    int debtId,
    double amount,
  ) => guardClientRepo(
    () => databaseService.updateData(
      endpoint: BackendEndPoint.updateDebt,
      rowid: debtId.toString(),
      data: {"amount": amount},
    ),
  );
}
