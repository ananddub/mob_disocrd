import 'package:drift/drift.dart';
import 'package:mob_disocrd/data/database/database.dart';
import 'package:mob_disocrd/main.dart';

class UserService {
  static final _instance = UserService._internal();
  factory UserService() => _instance;
  UserService._internal();

  Future<int> createUser(
    String username,
    String email,
    String? fullName,
    String? profilePic,
    bool isMain,
    String status,
    String? bio,
    String? colorCode,
    String? backgroundColor,
    String? backgroundPic,
  ) async {
    return await db.createUser(
      username,
      email,
      fullName,
      profilePic,
      isMain,
      status,
      bio,
      colorCode,
      backgroundColor,
      backgroundPic,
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

  Future<bool> updateUser(
    String username,
    String email,
    String? fullName,
    String? profilePic,
    String status,
    String? bio,
    String? colorCode,
    String? backgroundColor,
    String? backgroundPic,
    int id,
  ) async {
    return await db.updateUser(
          username,
          email,
          fullName,
          profilePic,
          status,
          bio,
          colorCode,
          backgroundColor,
          backgroundPic,
          id,
        ) >
        0;
  }

  Future<int> deleteUser(int id) async {
    return await db.deleteUser(id);
  }

  Future<int> deleteAllUsers() async {
    return await db.deleteUserAll(-1);
  }

  Future<void> updateStatus(String status, int id) async {
    await db.updateUserStatusById(status, id);
  }
}
