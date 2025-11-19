class GetMyClanListResponse {
  final String? responseCode;
  final String? message;
  final String? token;
  final List<MyClanListData>? data;
  final String? timestamp;

  GetMyClanListResponse({
    this.responseCode,
    this.message,
    this.token,
    this.data,
    this.timestamp,
  });

  factory GetMyClanListResponse.fromJson(Map<String, dynamic> json) {
    return GetMyClanListResponse(
      responseCode: json['responseCode'] as String?,
      message: json['message'] as String?,
      token: json['token'] as String?,
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => MyClanListData.fromJson(e as Map<String, dynamic>))
          .toList(),
      timestamp: json['timestamp'] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
        'responseCode': responseCode,
        'message': message,
        'token': token,
        'data': data?.map((e) => e.toJson()).toList(),
        'timestamp': timestamp,
      };
}

class MyClanListData {
  final String? id;
  final String? thriftId;
  final String? thriftCode;
  final String? cycleCode;
  final String? userId;
  final String? userName;
  final String? thriftName;
  final String? thriftContributionAmounts;
  final String? thriftTotalContributors;
  final String? startDate;
  final String? endDate;
  final String? individualContributionAmounts;
  final String? frequency;
  final String? currentCycle;
  final String? totalCycle;
  final String? active;
  final String? isStarted;
  final String? timestamp;

  MyClanListData({
    this.id,
    this.thriftId,
    this.thriftCode,
    this.cycleCode,
    this.userId,
    this.userName,
    this.thriftName,
    this.thriftContributionAmounts,
    this.thriftTotalContributors,
    this.startDate,
    this.endDate,
    this.individualContributionAmounts,
    this.frequency,
    this.currentCycle,
    this.totalCycle,
    this.active,
    this.isStarted,
    this.timestamp,
  });

  factory MyClanListData.fromJson(Map<String, dynamic> json) {
    return MyClanListData(
      id: json['id'] as String?,
      thriftId: json['thrift_id'] as String?,
      thriftCode: json['thrift_code'] as String?,
      cycleCode: json['cycle_code'] as String?,
      userId: json['user_id'] as String?,
      userName: json['user_name'] as String?,
      thriftName: json['thrift_name'] as String?,
      thriftContributionAmounts: json['thrift_contribution_amounts'] as String?,
      thriftTotalContributors: json['thrift_total_contributors'] as String?,
      startDate: json['start_date'] as String?,
      endDate: json['end_date'] as String?,
      individualContributionAmounts:
          json['individual_contribution_amounts'] as String?,
      frequency: json['frequency'] as String?,
      currentCycle: json['current_cycle'] as String?,
      totalCycle: json['total_cycle'] as String?,
      active: json['active'] as String?,
      isStarted: json['is_started'] as String?,
      timestamp: json['timestamp'] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'thrift_id': thriftId,
        'thrift_code': thriftCode,
        'cycle_code': cycleCode,
        'user_id': userId,
        'user_name': userName,
        'thrift_name': thriftName,
        'thrift_contribution_amounts': thriftContributionAmounts,
        'thrift_total_contributors': thriftTotalContributors,
        'start_date': startDate,
        'end_date': endDate,
        'individual_contribution_amounts': individualContributionAmounts,
        'frequency': frequency,
        'current_cycle': currentCycle,
        'total_cycle': totalCycle,
        'active': active,
        'is_started': isStarted,
        'timestamp': timestamp,
      };
}
