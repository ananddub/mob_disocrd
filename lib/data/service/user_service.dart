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
}
