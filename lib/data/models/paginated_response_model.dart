import 'package:json_annotation/json_annotation.dart';
import '../../domain/entities/paginated_response_entity.dart';

part 'paginated_response_model.g.dart';

@JsonSerializable(genericArgumentFactories: true)
class PaginatedResponseModel<T> extends PaginatedResponseEntity<T> {
  const PaginatedResponseModel({
    required super.items,
    required super.currentPage,
    required super.pageSize,
    required super.totalElements,
    required super.totalPages,
  });

  factory PaginatedResponseModel.fromJson(
    Map<String, dynamic> json,
    T Function(Object? json) fromJsonT,
  ) =>
      _$PaginatedResponseModelFromJson(json, fromJsonT);

  Map<String, dynamic> toJson(Object? Function(T value) toJsonT) =>
      _$PaginatedResponseModelToJson(this, toJsonT);
}
