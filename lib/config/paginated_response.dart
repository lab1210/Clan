class PaginationMeta {
  final int currentPage;
  final int lastPage;
  final int perPage;
  final int total;
  final int? from;
  final int? to;
  final String? path;
  final bool hasMorePages;

  PaginationMeta({
    required this.currentPage,
    required this.lastPage,
    required this.perPage,
    required this.total,
    this.from,
    this.to,
    this.path,
    required this.hasMorePages,
  });

  factory PaginationMeta.fromJson(Map<String, dynamic> json) {
    final currentPage = json['current_page'] ?? 1;
    final lastPage = json['last_page'] ?? 1;
    final to = json['to'] ?? 0;
    final total = json['total'] ?? 0;

    return PaginationMeta(
      currentPage: currentPage,
      lastPage: lastPage,
      perPage: json['per_page'] ?? 10,
      total: total,
      from: json['from'],
      to: to,
      path: json['path'],
      // We have more pages if the last item we received (to) is less than the total
      hasMorePages: to < total,
    );
  }
}

class PaginatedResponse<T> {
  final List<T> data;
  final PaginationMeta meta;

  PaginatedResponse({
    required this.data,
    required this.meta,
  });
}
