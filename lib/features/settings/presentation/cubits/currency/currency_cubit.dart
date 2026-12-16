import 'package:bloc/bloc.dart';

import '../../../../../core/services/storage/local_storage_service.dart';
import '../../../domain/entities/app_currency.dart';

export '../../../domain/entities/app_currency.dart';

/// Cubit storing and updating the selected display currency.
class CurrencyCubit extends Cubit<AppCurrency> {
  CurrencyCubit() : super(AppCurrency.syp) {
    _loadCurrency();
  }

  Future<void> _loadCurrency() async {
    final saved = await LocalStorageService.getItem(LocalStorageKeys.currency);
    emit(AppCurrency.fromCode(saved));
  }

  Future<void> setCurrency(AppCurrency currency) async {
    await LocalStorageService.setItem(LocalStorageKeys.currency, currency.code);
    if (state == currency) return;
    emit(currency);
  }
}
