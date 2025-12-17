// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AuthResponseModel _$AuthResponseModelFromJson(Map<String, dynamic> json) =>
    AuthResponseModel(
      token: json['token'] as String,
      profilePictureUrl: json['profilePictureUrl'] as String?,
      isAdmin: json['isAdmin'] as bool,
      twitterConnected: json['twitterConnected'] as bool,
    );

Map<String, dynamic> _$AuthResponseModelToJson(AuthResponseModel instance) =>
    <String, dynamic>{
      'token': instance.token,
      'profilePictureUrl': instance.profilePictureUrl,
      'isAdmin': instance.isAdmin,
      'twitterConnected': instance.twitterConnected,
    };
