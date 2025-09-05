import 'dart:convert';

class Res<T> {
  final String? message;
  final T? data;

  Res({this.message, this.data});

  @override
  String toString() => 'Res(message: $message, data: $data)';

  factory Res.fromMap(
    Map<String, dynamic> map,
    T Function(dynamic json)? fromData,
  ) {
    return Res<T>(
      message: map['message'] as String?,
      data: fromData != null ? fromData(map) : null,
    );
  }

  factory Res.fromJson(dynamic source, T Function(dynamic json)? fromData) {
    // Handle List responses (like from upload/multiple endpoint)
    if (source is List || (source is String && source.startsWith('['))) {
      final list =
          source is String ? json.decode(source) as List : source as List;
      return Res<T>(
        message: "success",
        // This assumes T is compatible with List<dynamic> or can be converted
        data: fromData != null ? fromData(list) : list as T,
      );
    }

    // Handle Map responses (normal case)
    final map =
        source is String
            ? json.decode(source) as Map<String, dynamic>
            : source as Map<String, dynamic>;

    return Res.fromMap(map, fromData);
  }

  String toJson() => json.encode({
    'message': message,
    'data': data is Map ? data : data?.toString(),
  });
}
