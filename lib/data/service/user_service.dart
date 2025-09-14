import 'package:mob_disocrd/data/models/user/user.dart';
import 'package:mob_disocrd/data/repository/local/tables.dart';

class UserService {
  static final _instance = UserService._internal();
  factory UserService() => _instance;
  UserService._internal();

  Future<int?> createUser(User user) async {
    return await Tables.user.create(user.toJson());
  }

  Future<List<User>> getAllUsers() async {
    final result = await Tables.user.getAll();
    return result?.map((json) => User.fromJson(json)).toList() ?? [];
  }

  Future<User?> getUserById(int id) async {
    final result = await Tables.user.getById(id);
    return result != null ? User.fromJson(result) : null;
  }

  Future<int?> updateUser(int id, User user) async {
    return await Tables.user.update(id, user.toJson());
  }

  Future<int?> deleteUser(int id) async {
    return await Tables.user.delete(id);
  }
}
