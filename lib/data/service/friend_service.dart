import 'package:drift/drift.dart';
import 'package:mob_disocrd/data/database/database.dart';
import 'package:mob_disocrd/main.dart';

class FriendService {
  static final _instance = FriendService._internal();
  factory FriendService() => _instance;
  FriendService._internal();

  Future<int?> createFriend(
    int? userId,
    int friendId,
    bool isAccepted,
    bool isBlocked,
    bool isFavorite,
    bool isRejected,
    bool isPending,
    String status,
  ) async {
    return await db.createFriend(
      userId,
      friendId,
      isAccepted,
      isBlocked,
      isFavorite,
      isRejected,
      isPending,
      status,
    );
  }

  Selectable<UserData> getAllFriends() {
    return db.getFreinds();
  }

  Selectable<GetFreindsByIdResult> getFriendById(int id) {
    return db.getFreindsById(id);
  }

  Future<int?> updateFriend(
    bool isAccepted,
    bool isBlocked,
    bool isFavorite,
    bool isRejected,
    bool isPending,
    String status,
    int id,
  ) async {
    return db.updateFreindStatus(
      isAccepted,
      isBlocked,
      isFavorite,
      isRejected,
      isPending,
      status,
      id,
    );
  }

  Future<int?> deleteFriend(int id) {
    return db.deleteFreindById(id);
  }
}
