import 'package:coinboxtest/model/res.dart';
import 'package:equatable/equatable.dart';

enum ConversionStatus { idle, loading, success, error }

class ConversionState extends Equatable {
  final ConversionStatus status;
  final String? errorMessage;
  final double convertedValue;
  final double exchangeRate;
  final Res? res;

  const ConversionState({
    this.status = ConversionStatus.idle,
    this.errorMessage,
    this.convertedValue = 0.0,
    this.exchangeRate = 0.0,
    this.res,
  });

  ConversionState copyWith({
    ConversionStatus? status,
    String? errorMessage,
    double? convertedValue,
    double? exchangeRate,
    Res? res,
  }) {
    return ConversionState(
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
      convertedValue: convertedValue ?? this.convertedValue,
      exchangeRate: exchangeRate ?? this.exchangeRate,
      res: res ?? this.res,
    );
  }

  @override
  List<Object?> get props => [
    status,
    errorMessage,
    convertedValue,
    exchangeRate,
    res,
  ];
}
