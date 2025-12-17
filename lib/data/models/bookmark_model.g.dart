// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bookmark_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BookmarkModel _$BookmarkModelFromJson(Map<String, dynamic> json) =>
    BookmarkModel(
      id: json['id'] as String,
      tweetId: json['tweetId'] as String,
      text: json['text'] as String,
      authorName: json['authorName'] as String,
      authorHandle: json['authorHandle'] as String,
      authorProfilePicture: json['authorProfilePicture'] as String?,
      category: json['category'] as String?,
      categoryColor: json['categoryColor'] as String?,
      tweetCreatedAt: json['tweetCreatedAt'] == null
          ? null
          : DateTime.parse(json['tweetCreatedAt'] as String),
      mediaUrl: json['mediaUrl'] as String?,
      url: json['url'] as String?,
    );

Map<String, dynamic> _$BookmarkModelToJson(BookmarkModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'tweetId': instance.tweetId,
      'text': instance.text,
      'authorName': instance.authorName,
      'authorHandle': instance.authorHandle,
      'authorProfilePicture': instance.authorProfilePicture,
      'category': instance.category,
      'categoryColor': instance.categoryColor,
      'tweetCreatedAt': instance.tweetCreatedAt?.toIso8601String(),
      'mediaUrl': instance.mediaUrl,
      'url': instance.url,
    };
