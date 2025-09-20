import 'package:mob_disocrd/data/models/user/user.dart';
import 'package:mob_disocrd/data/repository/local/tables.dart';

class UserService {
  static final _instance = UserService._internal();
  factory UserService() => _instance;
  UserService._internal();

  Future<int?> createUser(User user) async {
    return await Tables.user.create(user.toJson());
  }

  Stream<List<User>> getAllUsers() async* {
    await for (final result in Tables.user.getAll()) {
      yield result.map((json) => User.fromJson(json)).toList();
    }
  }

  Stream<User?> getUserById(int id) async* {
    await for (final result in Tables.user.getById(id)) {
      yield result != null ? User.fromJson(result) : null;
    }
  }

  Future<int?> updateUser(int id, User user) async {
    return await Tables.user.update(id, user.toJson());
  }

  Future<int?> deleteUser(int id) async {
    return await Tables.user.delete(id);
  }
}
