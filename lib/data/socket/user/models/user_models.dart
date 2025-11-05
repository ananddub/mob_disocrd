import 'package:mob_disocrd/data/database/database.dart';

/// User socket data model
class UserSocketData {
  final UserData user;
  final List<FreindData> friends;

  UserSocketData({
    required this.user,
    required this.friends,
  });

  Map<String, dynamic> toJson() {
    return {
      'user': user.toJson(),
      'friends': friends.map((f) => f.toJson()).toList(),
    };
  }
}

/// Friend request payload
class FriendRequestPayload {
  final Map<String, dynamic> user;

  FriendRequestPayload({required this.user});

  static FriendRequestPayload fromJson(Map<String, dynamic> json) {
    return FriendRequestPayload(user: json['user'] ?? {});
  }
}

/// Status update payload
class StatusUpdatePayload {
  final String status;
  final int userId;

  StatusUpdatePayload({
    required this.status,
    required this.userId,
  });

  static StatusUpdatePayload fromJson(Map<String, dynamic> json) {
    return StatusUpdatePayload(
      status: json['status']?.toString() ?? 'offline',
      userId: json['user_id'] ?? 0,
    );
  }
}
