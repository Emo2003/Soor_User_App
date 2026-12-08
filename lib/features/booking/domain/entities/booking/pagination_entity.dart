class PaginationEntity {
  num? currentPage;
  num? lastPage;
  num? perPage;
  num? total;
  num? from;
  num? to;

  PaginationEntity({
    this.currentPage,
    this.lastPage,
    this.perPage,
    this.total,
    this.from,
    this.to,
  });
}
