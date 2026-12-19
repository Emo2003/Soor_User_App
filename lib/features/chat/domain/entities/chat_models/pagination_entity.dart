class PaginationEntity {
  final int currentPage;
  final int perPage;
  final int total;

  PaginationEntity({
    required this.currentPage,
    required this.perPage,
    required this.total,
  });
}
