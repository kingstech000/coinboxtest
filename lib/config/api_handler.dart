import 'dart:convert';
import 'dart:developer';
import 'package:coinboxtest/config/either.dart';
import 'package:coinboxtest/model/failure.dart';
import 'package:coinboxtest/model/res.dart';
import 'package:dio/dio.dart';

Future<Either<Failure, Res<T>>> handleApiRequest<T>({
  required Future<Response> Function() request,
  required T Function(dynamic json) fromJson,
  bool expectListResponse = false,
}) async {
  try {
    final response = await request();
    log('API Response: ${response.data}');
    if (expectListResponse && response.data is List) {
      final listData = response.data as List;
      final res = Res<T>(message: "success", data: fromJson(listData));
      return Right(res);
    }
    final res = Res<T>.fromJson(response.data, (json) => fromJson(json));
    return Right(res);
  } on DioException catch (e) {
    log('API Error Response: ${e.response?.data}');
    try {
      final dynamic errorData = e.response?.data;
      final Map<String, dynamic> errorMap =
          errorData is String
              ? json.decode(errorData)
              : errorData as Map<String, dynamic>;

      final dynamic rawMessage = errorMap['message'];
      String errorMessage;

      if (rawMessage is String) {
        errorMessage = rawMessage;
      } else if (rawMessage is List) {
        errorMessage = rawMessage.join(', ');
      } else if (rawMessage is Map) {
        errorMessage = rawMessage.values.join(', ');
      } else {
        errorMessage = 'Something went wrong';
      }
      return Left(Failure(message: errorMessage));
    } catch (e) {
      log('Error parsing error response: $e');
      return Left(Failure(message: 'Unexpected error occurred.'));
    }
  }
}
