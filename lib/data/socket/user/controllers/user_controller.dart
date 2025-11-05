import 'package:flutter/widgets.dart';
import 'package:mob_disocrd/data/repo/user_service.dart';
import 'package:mob_disocrd/data/socket/user/models/user_models.dart';

/// Controller layer for user operations
class UserController {
  final _service = UserService();

  /// Handle user online event
  Future<void> onUserOnline(dynamic payload) async {
    final statusPayload = StatusUpdatePayload.fromJson(payload);
    await _service.updateStatus(statusPayload.status, statusPayload.userId);
  }

  /// Handle user offline event
  Future<void> onUserOffline(dynamic payload) async {
    final userId = payload['user_id'] ?? 0;
    await _service.updateStatus('offline', userId);
  }

  /// Handle friend request
  Future<void> onFriendRequest(dynamic payload) async {
    debugPrint("Friend request from $payload");
    final requestPayload = FriendRequestPayload.fromJson(payload);
    await _service.createUser(
      id: requestPayload.user['id'],
      username: requestPayload.user['username'],
      email: requestPayload.user['email'],
      fullName: requestPayload.user['full_name'],
      profilePic: requestPayload.user['profile_pic'],
      isMain: false,
      status: requestPayload.user['status'],
      customStatus: requestPayload.user['custom_status'],
      bio: requestPayload.user['bio'],
      colorCode: requestPayload.user['color_code'],
      backgroundColor: requestPayload.user['background_color'],
      backgroundPic: requestPayload.user['background_pic'],
      isBot: requestPayload.user['is_bot'] ?? false,
      isVerified: requestPayload.user['is_verified'] ?? false,
      is2faEnabled: requestPayload.user['is_2fa_enabled'] ?? false,
      isDeleted: requestPayload.user['is_deleted'] ?? false,
      accessToken: null,
      refreshToken: null,
    );
    // TODO: Create friend relationship when method is available
  }

  /// Handle friend accept
  Future<void> onFriendAccept(dynamic payload) async {
    final requestPayload = FriendRequestPayload.fromJson(payload);
    // await _service.createOrUpdateUser(requestPayload.user);
    // await _service.createFriend(requestPayload.user['id'], 'accepted');
  }

  /// Handle friend block
  Future<void> onFriendBlock(dynamic payload) async {
    final requestPayload = FriendRequestPayload.fromJson(payload);
    // await _service.createOrUpdateUser(requestPayload.user);
    // await _service.createFriend(requestPayload.user['id'], 'blocked');
  }

  /// Handle friend reject
  Future<void> onFriendReject(dynamic payload) async {
    // final friendId = payload['friend_id'] ?? 0;
    // await _service.deleteFriend(friendId);
  }

  /// Handle user update
  Future<void> onUserUpdate(dynamic payload) async {
    // final requestPayload = FriendRequestPayload.fromJson(payload);
    // await _service.createOrUpdateUser(requestPayload.user);
  }

  /// Handle online friends list
  void onOnlineList(dynamic payload) {
    // TODO: Process online friends list
    // debugPrint('Online friends list received');
  }

  /// Get user socket data
  Future<UserSocketData?> getUserSocketData() async {
    // return await _service.getUserSocketData();
  }

  /// Watch main user changes
  Stream<dynamic> watchMainUser() {
    // return _service.watchMainUser();
    return "" as Stream<dynamic>;
  }
}
