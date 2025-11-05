import 'package:drift/drift.dart';
import 'package:mob_disocrd/data/database/database.dart';
import 'package:mob_disocrd/main.dart';

class FriendService {
  static final _instance = FriendService._internal();
  factory FriendService() => _instance;
  FriendService._internal();

  Future<FreindData> createFriend(
    {
    required  friendId,
    required String status,
    required String? aliasName,
    required bool isAccepted,
    required bool isBlocked,
    required bool isFavorite,
    required bool isRejected,
    required bool isPending,
    required bool isDeleted,
    }
  ) async {
    final userId = await db.getMainUser().getSingle().then((value) => value.id);
    final value = await db.createFriend(
      userId,
      friendId,
      status,
      aliasName,
      isAccepted,
      isBlocked,
      isFavorite,
      isRejected,
      isPending,
      isDeleted,
    );
    return value.first;
  }

  Selectable<UserData> getAllFriends() {
    return db.getFreinds();
  }

  // Selectable<GetFreindsByIdResult> getFriendById(int id) {
  //   // return db.getFreindsById(id);
  // }

  Selectable<FreindData?> getFreindsOnly() {
    return db.getFreindsOnly();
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
