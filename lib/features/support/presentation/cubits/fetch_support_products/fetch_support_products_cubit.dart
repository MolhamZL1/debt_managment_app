import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

import '../../../domain/entities/support_product_entity.dart';
import '../../../domain/repo/support_repo.dart';

part 'fetch_support_products_state.dart';

/// Cubit responsible for loading available support purchase options.
class FetchSupportProductsCubit extends Cubit<FetchSupportProductsState> {
  FetchSupportProductsCubit(this._supportRepo)
    : super(FetchSupportProductsInitial());

  final SupportRepo _supportRepo;

  Future<void> fetchProducts() async {
    emit(FetchSupportProductsLoading());
    final result = await _supportRepo.fetchProducts();
    result.fold(
      (failure) => emit(FetchSupportProductsError(message: failure.errMessage)),
      (products) => emit(FetchSupportProductsSuccess(products: products)),
    );
  }
}
