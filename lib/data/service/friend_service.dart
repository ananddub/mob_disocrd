import 'package:mob_disocrd/data/models/friend/friend.dart';
import 'package:mob_disocrd/data/repository/local/tables.dart';

class FriendService {
  static final _instance = FriendService._internal();
  factory FriendService() => _instance;
  FriendService._internal();

  Future<int?> createFriend(Friend friend) async {
    return await Tables.friend.create(friend.toJson());
  }

  Stream<List<Friend>> getAllFriends() async* {
    await for (final result in Tables.friend.getAll()) {
    yield result.map((json) => Friend.fromJson(json)).toList(); }
  }

  Stream<Friend?> getFriendById(int id) async* {
    await for (final result in Tables.friend.getById(id)) {
    yield result != null ? Friend.fromJson(result) : null; }
  }

  Future<int?> updateFriend(int id, Friend friend) async {
    return await Tables.friend.update(id, friend.toJson());
  }

  Future<int?> deleteFriend(int id) async {
    return await Tables.friend.delete(id);
  }
}
