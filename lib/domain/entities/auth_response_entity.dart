import 'package:equatable/equatable.dart';

/// Authentication response entity
class AuthResponseEntity extends Equatable {
  final String token;
  final String? profilePictureUrl;
  final bool isAdmin;
  final bool twitterConnected;

  const AuthResponseEntity({
    required this.token,
    this.profilePictureUrl,
    required this.isAdmin,
    required this.twitterConnected,
  });

  @override
  List<Object?> get props => [
        token,
        profilePictureUrl,
        isAdmin,
        twitterConnected,
      ];
}
