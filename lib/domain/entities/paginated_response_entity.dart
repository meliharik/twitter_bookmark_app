import 'package:equatable/equatable.dart';

/// Paginated response entity for list responses
class PaginatedResponseEntity<T> extends Equatable {
  final List<T> items;
  final int currentPage;
  final int pageSize;
  final int totalElements;
  final int totalPages;

  const PaginatedResponseEntity({
    required this.items,
    required this.currentPage,
    required this.pageSize,
    required this.totalElements,
    required this.totalPages,
  });

  bool get hasMore => currentPage < totalPages;

  @override
  List<Object?> get props => [
        items,
        currentPage,
        pageSize,
        totalElements,
        totalPages,
      ];
}
