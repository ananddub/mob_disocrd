import 'package:drift/drift.dart';
import 'package:mob_disocrd/data/database/database.dart';
import 'package:mob_disocrd/main.dart';

class UserPresenceService {
  static final _instance = UserPresenceService._internal();
  factory UserPresenceService() => _instance;
  UserPresenceService._internal();

  Future<UserPresenceData> createUserPresence({
    required int userId,
    String status = 'offline',
    String? customStatus,
    String? customStatusEmoji,
    int? customStatusExpiresAt,
    String? activity,
  }) async {
    final result = await db.createUserPresence(
      userId,
      status,
      customStatus,
      customStatusEmoji,
      customStatusExpiresAt,
      activity,
    );
    return result.first;
  }

  Selectable<UserPresenceData> getAllUserPresences() {
    return db.getAllUserPresences();
  }

  Selectable<UserPresenceData?> getUserPresenceByUserId(int userId) {
    return db.getUserPresenceByUserId(userId);
  }

  Selectable<UserPresenceData> getUserPresencesByStatus(String status) {
    return db.getUserPresencesByStatus(status);
  }

  Future<int> updateUserPresence({
    required int userId,
    required String status,
    String? customStatus,
    String? customStatusEmoji,
    int? customStatusExpiresAt,
    String? activity,
  }) async {
    return await db.updateUserPresence(
      status,
      customStatus,
      customStatusEmoji,
      customStatusExpiresAt,
      activity,
      userId,
    );
  }

  Future<int> updateUserPresenceStatus({
    required int userId,
    required String status,
  }) async {
    return await db.updateUserPresenceStatus(status, userId);
  }

  Future<int> deleteUserPresence(int userId) async {
    return await db.deleteUserPresence(userId);
  }
}
