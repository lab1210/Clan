// class BaseResponse<T> {
//   final bool? status;
//   final String? message;
//   final int statusCode;
//   final T? data;

//   BaseResponse({
//     required this.status,
//     required this.statusCode,
//     this.message,
//     this.data,
//   });

//   final isSuccess = statusCode == 200;
//   factory BaseResponse.fromMap(
//     Map<String, dynamic> json,
//     int statusCode, {
//     T Function(dynamic json)? fromJson,
//   }) {
//     final isSuccess = statusCode == 200;

//     return BaseResponse<T>(
//       status: isSuccess,
//       message: json["message"] ?? '',
//       data: isSuccess && fromJson != null ? fromJson(json["data"]) : null,
//     );
//   }

//   // factory BaseResponse.fromMap(Map<String, dynamic> json) => BaseResponse<T>(
//   //       status: json["status"],
//   //       message: json["message"] != null && json["message"] != null
//   //           ? json["message"]
//   //           : '',
//   //       data: json["data"],
//   //     );

//   @override
//   String toString() =>
//       'BaseResponse(success: $status, message: $message, data: $data)';
// }

class BaseResponse<T> {
  final bool status;
  final String? message;
  final T? data;
  final int? statusCode;

  BaseResponse({
    required this.status,
    required this.message,
    this.data,
    this.statusCode,
  });

  // Make this method generic
  factory BaseResponse.fromMap(
    dynamic json,
    int statusCode, {
    T Function(dynamic json)? fromJson,
  }) {
    if (fromJson != null && json != null) {
      return BaseResponse<T>(
        status: json['status'] ?? false,
        message: json['message'] ?? '',
        data: fromJson(json['data']),
        statusCode: statusCode,
      );
    } else {
      return BaseResponse<T>(
        status: json['status'] ?? false,
        message: json['message'] ?? '',
        data: null,
        statusCode: statusCode,
      );
    }
  }
}
