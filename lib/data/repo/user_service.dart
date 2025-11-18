import 'package:drift/drift.dart';
import 'package:mob_disocrd/data/database/database.dart';
import 'package:mob_disocrd/main.dart';

class UserService {
  static final _instance = UserService._internal();
  factory UserService() => _instance;
  UserService._internal();

  Future<int> createUser({
    required String username,
    required String email,
    required String? fullName,
    required String? profilePic,
    required bool isMain,
    required String status,
    String? customStatus,
    required String? bio,
    required String? colorCode,
    required String? backgroundColor,
    required String? backgroundPic,
    bool isBot = false,
    bool isVerified = false,
    bool is2faEnabled = false,
    bool isDeleted = false,
    String? accessToken,
    String? refreshToken,
    required int id,
    bool executeMain = false,
    bool isSilent = false,
  }) async {
    final mydb = isSilent ? silentDb : db;
    final value = await mydb.getMainUser().getSingleOrNull();
    if (value != null && value.id == id && !executeMain) {
      print("User with id $id is already the main user.");
      return 0;
    }
    return await mydb.createUser(
      id,
      username,
      email,
      fullName,
      profilePic,
      isMain,
      status,
      customStatus,
      bio,
      colorCode,
      backgroundColor,
      backgroundPic,
      isBot,
      isVerified,
      is2faEnabled,
      isDeleted,
      accessToken,
      refreshToken,
    );
  }

  Selectable<UserData> getAllUsers() {
    return db.getAllUsers();
  }

  Selectable<UserData> getUserById(int id) {
    return db.getUserById(id);
  }

  Selectable<UserData?> getMainUser() {
    return db.getMainUser();
  }

  Future<void> updateAccessToken(
    String accessToken,
    int id, {
    bool isSilent = false,
  }) async {
    final mydb = isSilent ? silentDb : db;
    await mydb.updateAccessToken(accessToken, id);
  }

  Future<void> updateRefreshToken(
    String refreshToken,
    int id, {
    bool isSilent = false,
  }) async {
    final mydb = isSilent ? silentDb : db;
    await mydb.updateRefreshToken(refreshToken, id);
  }

  Future<void> updateAccessAndRefreshToken(
    String accessToken,
    String refreshToken,
    int id, {
    bool isSilent = false,
  }) async {
    final mydb = isSilent ? silentDb : db;
    await mydb.updateAccessAndRefreshToken(accessToken, refreshToken, id);
  }

  Future<bool> updateUser(
    String username,
    String email,
    String? fullName,
    String? profilePic,
    String status,
    String? customStatus,
    String? bio,
    String? colorCode,
    String? backgroundColor,
    String? backgroundPic,
    int id, {
    bool isSilent = false,
  }) async {
    final mydb = isSilent ? silentDb : db;
    return await mydb.updateUser(
          username,
          email,
          fullName,
          profilePic,
          status,
          customStatus,
          bio,
          colorCode,
          backgroundColor,
          backgroundPic,
          id,
        ) >
        0;
  }

  Future<int> deleteUser(int id, {bool isSilent = false}) async {
    final mydb = isSilent ? silentDb : db;
    return await mydb.deleteUser(id);
  }

  Future<int> deleteAllUsers({bool isSilent = false}) async {
    final mydb = isSilent ? silentDb : db;
    return await mydb.deleteUserAll(-1);
  }

  Future<void> updateStatus(
    String status,
    int id, {
    bool isSilent = false,
  }) async {
    final mydb = isSilent ? silentDb : db;
    await mydb.updateUserStatusById(status, id);
  }
}
