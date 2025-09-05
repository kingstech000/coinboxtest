import 'dart:convert';
import 'dart:developer';
import 'package:coinboxtest/constants/api_endpoint.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

Dio connect() {
  BaseOptions options = BaseOptions(
    baseUrl: ApiEndpoint.baseUrl,
    connectTimeout: const Duration(seconds: 30),
    receiveTimeout: const Duration(seconds: 30),
    responseType: ResponseType.plain,
  );

  final Dio dio = Dio(options);

  dio.interceptors.add(
    InterceptorsWrapper(
      onRequest: (options, handler) {
        if (kDebugMode) {
          log('🔗 Request: ${options.uri}');
          if (options.data != null && options.data is! FormData) {
            final formattedPayload = const JsonEncoder.withIndent(
              '  ',
            ).convert(options.data);
            log('📦 Payload: $formattedPayload');
          }
        }

        return handler.next(options);
      },
      onResponse: (response, handler) {
        if (kDebugMode) {
          log("✅ Response Status: ${response.statusCode}");
          log("📄 Response Body: ${response.data}");
        }
        return handler.next(response);
      },
      onError: (DioException e, handler) {
        if (kDebugMode) {
          log("❌ API Error: ${e.message}");
          log("❌ Error Response: ${e.response?.data}");
        }
        return handler.next(e);
      },
    ),
  );

  return dio;
}
