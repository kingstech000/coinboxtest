import 'package:coinboxtest/main.dart';

class ApiEndpoint {
  static String get apiKey => dotenv.env['API_KEY'] ?? '';
  static String get baseUrl => dotenv.env['BASE_URL'] ?? '';

  static final convert = "/v6/$apiKey/pair";
}
