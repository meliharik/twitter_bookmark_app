import 'package:equatable/equatable.dart';

/// Bookmark entity representing a bookmarked tweet in the domain layer
class BookmarkEntity extends Equatable {
  final String id;
  final String tweetId;
  final String text;
  final String authorName;
  final String authorHandle;
  final String? authorProfilePicture;
  final String? category;
  final String? categoryColor;
  final DateTime? tweetCreatedAt;
  final String? mediaUrl;
  final String? url;

  const BookmarkEntity({
    required this.id,
    required this.tweetId,
    required this.text,
    required this.authorName,
    required this.authorHandle,
    this.authorProfilePicture,
    this.category,
    this.categoryColor,
    this.tweetCreatedAt,
    this.mediaUrl,
    this.url,
  });

  BookmarkEntity copyWith({
    String? id,
    String? tweetId,
    String? text,
    String? authorName,
    String? authorHandle,
    String? authorProfilePicture,
    String? category,
    String? categoryColor,
    DateTime? tweetCreatedAt,
    String? mediaUrl,
    String? url,
  }) {
    return BookmarkEntity(
      id: id ?? this.id,
      tweetId: tweetId ?? this.tweetId,
      text: text ?? this.text,
      authorName: authorName ?? this.authorName,
      authorHandle: authorHandle ?? this.authorHandle,
      authorProfilePicture: authorProfilePicture ?? this.authorProfilePicture,
      category: category ?? this.category,
      categoryColor: categoryColor ?? this.categoryColor,
      tweetCreatedAt: tweetCreatedAt ?? this.tweetCreatedAt,
      mediaUrl: mediaUrl ?? this.mediaUrl,
      url: url ?? this.url,
    );
  }

  @override
  List<Object?> get props => [
        id,
        tweetId,
        text,
        authorName,
        authorHandle,
        authorProfilePicture,
        category,
        categoryColor,
        tweetCreatedAt,
        mediaUrl,
        url,
      ];
}
