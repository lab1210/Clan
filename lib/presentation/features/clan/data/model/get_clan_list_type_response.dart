class GetClanListTypeResponse {
  final String? responseCode;
  final String? message;
  final List<ThriftData>? data;
  final String? timestamp;

  GetClanListTypeResponse({
    this.responseCode,
    this.message,
    this.data,
    this.timestamp,
  });

  factory GetClanListTypeResponse.fromJson(Map<String, dynamic> json) {
    return GetClanListTypeResponse(
      responseCode: json['responseCode'] as String?,
      message: json['message'] as String?,
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => ThriftData.fromJson(e as Map<String, dynamic>))
          .toList(),
      timestamp: json['timestamp'] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
        'responseCode': responseCode,
        'message': message,
        'data': data?.map((e) => e.toJson()).toList(),
        'timestamp': timestamp,
      };
}

class ThriftData {
  final String? id;
  final String? thriftCode;
  final String? thriftTitle;
  final String? members;
  final String? status;
  final String? timestamp;

  ThriftData({
    this.id,
    this.thriftCode,
    this.thriftTitle,
    this.members,
    this.status,
    this.timestamp,
  });

  factory ThriftData.fromJson(Map<String, dynamic> json) {
    return ThriftData(
      id: json['id'] as String?,
      thriftCode: json['thrift_code'] as String?,
      thriftTitle: json['thrift_title'] as String?,
      members: json['members'] as String?,
      status: json['status'] as String?,
      timestamp: json['timestamp'] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'thrift_code': thriftCode,
        'thrift_title': thriftTitle,
        'members': members,
        'status': status,
        'timestamp': timestamp,
      };
}
