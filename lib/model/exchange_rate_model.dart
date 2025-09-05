class ExchangeRateModel {
  final String result;
  final String documentation;
  final String termsOfUse;
  final int timeLastUpdateUnix;
  final String timeLastUpdateUtc;
  final int timeNextUpdateUnix;
  final String timeNextUpdateUtc;
  final String baseCode;
  final String targetCode;
  final double conversionRate;

  ExchangeRateModel({
    required this.result,
    required this.documentation,
    required this.termsOfUse,
    required this.timeLastUpdateUnix,
    required this.timeLastUpdateUtc,
    required this.timeNextUpdateUnix,
    required this.timeNextUpdateUtc,
    required this.baseCode,
    required this.targetCode,
    required this.conversionRate,
  });

  factory ExchangeRateModel.fromJson(Map<String, dynamic> json) {
    return ExchangeRateModel(
      result: json['result'] as String,
      documentation: json['documentation'] as String,
      termsOfUse: json['terms_of_use'] as String,
      timeLastUpdateUnix: json['time_last_update_unix'] as int,
      timeLastUpdateUtc: json['time_last_update_utc'] as String,
      timeNextUpdateUnix: json['time_next_update_unix'] as int,
      timeNextUpdateUtc: json['time_next_update_utc'] as String,
      baseCode: json['base_code'] as String,
      targetCode: json['target_code'] as String,
      conversionRate: (json['conversion_rate'] as num).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'result': result,
      'documentation': documentation,
      'terms_of_use': termsOfUse,
      'time_last_update_unix': timeLastUpdateUnix,
      'time_last_update_utc': timeLastUpdateUtc,
      'time_next_update_unix': timeNextUpdateUnix,
      'time_next_update_utc': timeNextUpdateUtc,
      'base_code': baseCode,
      'target_code': targetCode,
      'conversion_rate': conversionRate,
    };
  }
}
