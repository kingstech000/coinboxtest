import 'dart:async';
import 'package:coinboxtest/view_model/conversion_view_model/conversion_state.dart';
import 'package:coinboxtest/core/repository/conversion_repository.dart';
import 'package:coinboxtest/core/utils/toast_service.dart';
import 'package:coinboxtest/model/currency_model.dart';
import 'package:coinboxtest/model/exchange_rate_model.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class ConversionViewModel extends StateNotifier<ConversionState> {
  final ConversionRepository _conversionRepository;
  final Ref? ref;

  ConversionViewModel(this._conversionRepository, {this.ref})
    : super(const ConversionState());

  Future<bool> convert({
    required Currency fromCurrency,
    required Currency toCurrency,
    required double amount,
  }) async {
    state = state.copyWith(status: ConversionStatus.loading);
    final result = await _conversionRepository.convertCurrency(
      fromCurrency: fromCurrency.code,
      toCurrency: toCurrency.code,
    );
    return result.fold(
      (failure) {
        ToastService().showError(failure.message);
        state = state.copyWith(status: ConversionStatus.idle);
        return false;
      },
      (res) {
        final exchangeRate =
            ExchangeRateModel.fromJson(res.data!).conversionRate;
        final convertedValue = amount * exchangeRate;
        state = state.copyWith(
          status: ConversionStatus.success,
          convertedValue: convertedValue,
          exchangeRate: exchangeRate,
        );
        return true;
      },
    );
  }
}

// Provider for ConversionViewModel
final conversionViewModel =
    StateNotifierProvider<ConversionViewModel, ConversionState>((ref) {
      final conversionRepository = ref.watch(conversionRepositoryProvider);
      return ConversionViewModel(conversionRepository, ref: ref);
    });

// Provider for ConversionRepository
final conversionRepositoryProvider = Provider<ConversionRepository>(
  (ref) => ConversionRepository(),
);
