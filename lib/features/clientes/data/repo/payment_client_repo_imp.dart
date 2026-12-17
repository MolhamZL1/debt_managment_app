import 'package:dartz/dartz.dart';
import 'package:debt_managment_app/core/entities/payment_entity.dart';
import 'package:debt_managment_app/core/errors/failures.dart';
import 'package:debt_managment_app/core/models/payment_model.dart';
import 'package:debt_managment_app/features/clientes/domain/repo/payment_client_repo.dart';

import '../../../../core/services/local_database/core/database_service.dart';
import '../../../../core/utils/backend_endpoints.dart';
import 'client_repo_error_mapper.dart';

class PaymentClientRepoImp implements PaymentClientRepo {
  final DatabaseService databaseService;

  PaymentClientRepoImp({required this.databaseService});

  @override
  Future<Either<Failure, void>> addPaymentToClient(
    int clientId,
    double amount,
    String? description,
  ) => guardClientRepo(
    () => databaseService.addData(
      endpoint: BackendEndPoint.addPayment,
      data: {"client_id": clientId, "amount": amount, "notes": description},
    ),
  );

  @override
  Future<Either<Failure, void>> deletePaymentFromClient(int paymentId) =>
      guardClientRepo(
        () => databaseService.deleteData(
          endpoint: BackendEndPoint.deletePayment,
          rowid: paymentId.toString(),
        ),
      );

  @override
  Future<Either<Failure, List<PaymentEntity>>> getAllPaymentsOfClient(
    int clientId, {
    int page = 1,
  }) => guardClientRepo(() async {
    final data = await databaseService.getData(
      endpoint: BackendEndPoint.paymentsClinet,
      rowid: clientId.toString(),
      quary: {"page": page},
    );
    return List<PaymentEntity>.from(
      data["result"]["data"].map((e) => PaymentModel.fromJson(e).toEntity()),
    );
  });

  @override
  Future<Either<Failure, void>> updatePaymentFromClient(
    int paymentId,
    double amount,
  ) => guardClientRepo(
    () => databaseService.updateData(
      endpoint: BackendEndPoint.updatePayment,
      rowid: paymentId.toString(),
      data: {"amount": amount},
    ),
  );
}
