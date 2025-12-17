// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserModel _$UserModelFromJson(Map<String, dynamic> json) => UserModel(
  id: json['id'] as String,
  email: json['email'] as String,
  fullName: json['fullName'] as String,
  profilePictureUrl: json['profilePictureUrl'] as String?,
  isAdmin: json['isAdmin'] as bool? ?? false,
  twitterConnected: json['twitterConnected'] as bool? ?? false,
);

Map<String, dynamic> _$UserModelToJson(UserModel instance) => <String, dynamic>{
  'id': instance.id,
  'email': instance.email,
  'fullName': instance.fullName,
  'profilePictureUrl': instance.profilePictureUrl,
  'isAdmin': instance.isAdmin,
  'twitterConnected': instance.twitterConnected,
};
