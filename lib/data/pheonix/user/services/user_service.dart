import 'package:mob_disocrd/data/database/database.dart';
import 'package:mob_disocrd/data/repo/tables.dart';
import 'package:mob_disocrd/data/pheonix/user/user_socket.dart';
import 'package:mob_disocrd/data/pheonix/user/constants/user_constants.dart';

/// Professional user service for socket operations
class UserSocketService {
  UserSocketService._();
  static final UserSocketService _instance = UserSocketService._();
  static UserSocketService get instance => _instance;

  /// Send friend request
  Future<void> sendFriendRequest(int friendId) async {
    final mainUser = await Tables.user.getMainUser().getSingleOrNull();
    if (mainUser == null) return;

    // Create friend request in database
    final value = await Tables.friend.createFriend(
      friendId: friendId,
      status: 'pending',
      aliasName: null,
      isAccepted: false,
      isBlocked: false,
      isFavorite: false,
      isRejected: false,
      isPending: true,
      isDeleted: false,
    );

    // Send via socket
    // UserSocket.push(UserEventType.request, {'friend_id': value.friendId});
  }

  /// Accept friend request
  Future<void> acceptFriendRequest(int friendId) async {
    // await Tables.friend.updateFreindStatus(
    //   id: friendId,
    //   is_accepted: true,
    //   is_blocked: false,
    //   is_favorite: false,
    //   is_rejected: false,
    //   is_pending: false,
    //   status: 'accepted',
    // );

    // UserSocket.push(UserEventType.accept, {'friend_id': friendId});
  }

  /// Block friend
  Future<void> blockFriend(int friendId) async {
    // await Tables.friend.updateFreindStatus(
    //   id: friendId,
    //   is_accepted: false,
    //   is_blocked: true,
    //   is_favorite: false,
    //   is_rejected: false,
    //   is_pending: false,
    //   status: 'blocked',
    // );

    // UserSocket.push(UserEventType.block, {'friend_id': friendId});
  }

  /// Update user status
  Future<void> updateStatus(String status) async {
    final mainUser = await Tables.user.getMainUser().getSingleOrNull();
    if (mainUser == null) return;

    // await Tables.user.updateUserStatusById(id: mainUser.id, status: status);

    final updatedUser = await Tables.user.getMainUser().getSingleOrNull();
    if (updatedUser != null) {
      // UserSocket.push(UserEventType.update, updatedUser.toJson());
    }
  }
}
