import 'package:bloc/bloc.dart';
import 'package:debt_managment_app/features/clientes/domain/repo/clientes_repo.dart';
import 'package:meta/meta.dart';

part 'update_client_state.dart';

/// Handles updating a client's phone number and address.
class UpdateClientCubit extends Cubit<UpdateClientState> {
  UpdateClientCubit(this.clientesRepo) : super(UpdateClientInitial());

  final ClientesRepo clientesRepo;

  Future<void> updateClient({
    required int clientId,
    String? phone,
    String? address,
  }) async {
    emit(UpdateClientLoading());

    final result = await clientesRepo.updateCliente(
      clienteId: clientId,
      phone: phone,
      address: address,
    );

    result.fold(
      (failure) => emit(UpdateClientError(message: failure.errMessage)),
      (_) => emit(UpdateClientSuccess()),
    );
  }
}
