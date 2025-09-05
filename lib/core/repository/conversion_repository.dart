import 'package:coinboxtest/config/api_handler.dart';
import 'package:coinboxtest/config/dio_mixin.dart';
import 'package:coinboxtest/config/either.dart';
import 'package:coinboxtest/constants/api_endpoint.dart';
import 'package:coinboxtest/model/failure.dart';
import 'package:coinboxtest/model/res.dart';

class ConversionRepository {
  Future<Either<Failure, Res<Map<String, dynamic>>>> convertCurrency({
    required String fromCurrency,
    required String toCurrency,
  }) async {
    return handleApiRequest(
      request:
          () => connect().get(
            "${ApiEndpoint.convert}/$fromCurrency/$toCurrency",
          ),
      fromJson: (json) => json,
    );
  }
}
