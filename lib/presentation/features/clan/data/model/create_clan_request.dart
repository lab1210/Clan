class CreateClanRequest {
  final String thriftCode;
  final String cycleCode;
  final String userId;
  final String thriftName;
  final String thriftContributionAmounts;
  final String thriftTotalContributors;
  final String startDate;
  final String endDate;
  final String frequency;

  CreateClanRequest({
    required this.thriftCode,
    required this.cycleCode,
    required this.userId,
    required this.thriftName,
    required this.thriftContributionAmounts,
    required this.thriftTotalContributors,
    required this.startDate,
    required this.endDate,
    required this.frequency,
  });

  factory CreateClanRequest.fromJson(Map<String, dynamic> json) {
    return CreateClanRequest(
      thriftCode: json['thrift_code'] as String,
      cycleCode: json['cycle_code'] as String,
      userId: json['user_id'] as String,
      thriftName: json['thrift_name'] as String,
      thriftContributionAmounts: json['thrift_contribution_amounts'] as String,
      thriftTotalContributors: json['thrift_total_contributors'] as String,
      startDate: json['start_date'] as String,
      endDate: json['end_date'] as String,
      frequency: json['frequency'] as String,
    );
  }

  Map<String, dynamic> toJson() => {
        'thrift_code': thriftCode,
        'cycle_code': cycleCode,
        'user_id': userId,
        'thrift_name': thriftName,
        'thrift_contribution_amounts': thriftContributionAmounts,
        'thrift_total_contributors': thriftTotalContributors,
        'start_date': startDate,
        'end_date': endDate,
        'frequency': frequency,
      };
}
