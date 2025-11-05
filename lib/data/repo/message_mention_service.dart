import 'package:drift/drift.dart';
import 'package:mob_disocrd/data/database/database.dart';
import 'package:mob_disocrd/main.dart';

class MessageMentionService {
  static final _instance = MessageMentionService._internal();
  factory MessageMentionService() => _instance;
  MessageMentionService._internal();

  Future<MessageMentionData> createMessageMention({
    required String messageId,
    int? userId,
    int? roleId,
  }) async {
    final result = await db.createMessageMention(messageId, userId, roleId);
    return result.first;
  }

  Selectable<MessageMentionData> getAllMessageMentions() {
    return db.getAllMessageMentions();
  }

  Selectable<MessageMentionData> getMessageMentionsByMessageId(
    String messageId,
  ) {
    return db.getMessageMentionsByMessageId(messageId);
  }

  Selectable<MessageMentionData> getMessageMentionsByUserId(int userId) {
    return db.getMessageMentionsByUserId(userId);
  }

  Selectable<MessageMentionData> getMessageMentionsByRoleId(int roleId) {
    return db.getMessageMentionsByRoleId(roleId);
  }

  Future<int> deleteMessageMention(int id) async {
    return await db.deleteMessageMention(id);
  }
}
