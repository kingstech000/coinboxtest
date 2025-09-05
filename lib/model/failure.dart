class Failure {
  final String message;
  final String? error;
  final int? statusCode;

  Failure({required this.message, this.error, this.statusCode});

  factory Failure.fromJson(Map<String, dynamic> json) {
    return Failure(
      message: json['message'] ?? 'Unknown error occurred',
      error: json['error'],
      statusCode: json['statusCode'],
    );
  }

  @override
  String toString() => message;
}
