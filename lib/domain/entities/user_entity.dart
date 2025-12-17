import 'package:equatable/equatable.dart';

/// User entity representing a user in the domain layer
class UserEntity extends Equatable {
  final String id;
  final String email;
  final String fullName;
  final String? profilePictureUrl;
  final bool isAdmin;
  final bool twitterConnected;

  const UserEntity({
    required this.id,
    required this.email,
    required this.fullName,
    this.profilePictureUrl,
    this.isAdmin = false,
    this.twitterConnected = false,
  });

  @override
  List<Object?> get props => [
        id,
        email,
        fullName,
        profilePictureUrl,
        isAdmin,
        twitterConnected,
      ];
}
