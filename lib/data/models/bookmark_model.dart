import 'package:json_annotation/json_annotation.dart';
import '../../domain/entities/bookmark_entity.dart';

part 'bookmark_model.g.dart';

@JsonSerializable()
class BookmarkModel extends BookmarkEntity {
  const BookmarkModel({
    required super.id,
    required super.tweetId,
    required super.text,
    required super.authorName,
    required super.authorHandle,
    super.authorProfilePicture,
    super.category,
    super.categoryColor,
    super.tweetCreatedAt,
    super.mediaUrl,
    super.url,
  });

  factory BookmarkModel.fromJson(Map<String, dynamic> json) =>
      _$BookmarkModelFromJson(json);

  Map<String, dynamic> toJson() => _$BookmarkModelToJson(this);

  factory BookmarkModel.fromEntity(BookmarkEntity entity) {
    return BookmarkModel(
      id: entity.id,
      tweetId: entity.tweetId,
      text: entity.text,
      authorName: entity.authorName,
      authorHandle: entity.authorHandle,
      authorProfilePicture: entity.authorProfilePicture,
      category: entity.category,
      categoryColor: entity.categoryColor,
      tweetCreatedAt: entity.tweetCreatedAt,
      mediaUrl: entity.mediaUrl,
      url: entity.url,
    );
  }
}
