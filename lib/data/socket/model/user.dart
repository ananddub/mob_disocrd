import 'package:mob_disocrd/data/database/database.dart';

class UserDataSocket {
  final UserData user;
  final List<FreindData> friends;

  UserDataSocket({required this.user, required this.friends});

  factory UserDataSocket.fromJson(Map<String, dynamic> json) {
    return UserDataSocket(
      user: UserData.fromJson(json['user']),
      friends: (json['friends'] as List)
          .map((e) => FreindData.fromJson(e))
          .toList(),
    );
  }
  toMap() {
    return {
      'user': {
        'id': user.id,
        'username': user.username,
        'email': user.email,
        'full_name': user.fullName,
        'profile_pic': user.profilePic,
        'is_main': user.isMain ? 1 : 0,
        'status': user.status,
        'bio': user.bio,
        'color_code': user.colorCode,
        'background_color': user.backgroundColor,
        'background_pic': user.backgroundPic,
      },
      'friends': friends
          .map(
            (e) => {
              'user_id': e.userId,
              'friend_id': e.friendId,
              'is_blocked': e.isBlocked ? 1 : 0,
              'is_favorite': e.isFavorite ? 1 : 0,
              'is_pending': e.isPending ? 1 : 0,
              'is_accepted': e.isAccepted ? 1 : 0,
              'is_rejected': e.isRejected ? 1 : 0,
              'created_at': e.createdAt,
              'updated_at': e.updatedAt,
            },
          )
          .toList(),
    };
  }

  Map<String, dynamic> toJson() {
    return {
      'user': user.toJson(),
      'friends': friends.map((e) => e.toJson()).toList(),
    };
  }
}
