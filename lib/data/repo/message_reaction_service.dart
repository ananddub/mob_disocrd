import 'package:drift/drift.dart';
import 'package:mob_disocrd/data/database/database.dart';
import 'package:mob_disocrd/main.dart';

class MessageReactionService {
  static final _instance = MessageReactionService._internal();
  factory MessageReactionService() => _instance;
  MessageReactionService._internal();

  Future<MessageReactionData> createMessageReaction({
    required String messageId,
    required int userId,
    required String emoji,
    String? emojiId,
  }) async {
    final result = await db.createMessageReaction(messageId, userId, emoji, emojiId);
    return result.first;
  }

  Selectable<MessageReactionData> getAllMessageReactions() {
    return db.getAllMessageReactions();
  }

  Selectable<MessageReactionData> getMessageReactionsByMessageId(
    String messageId,
  ) {
    return db.getMessageReactionsByMessageId(messageId);
  }

  Selectable<MessageReactionData> getMessageReactionsByUserId(int userId) {
    return db.getMessageReactionsByUserId(userId);
  }

  Future<int> deleteMessageReaction(int id) async {
    return await db.deleteMessageReaction(id);
  }

  Future<int> deleteMessageReactionByUserAndEmoji({
    required String messageId,
    required int userId,
    required String emoji,
  }) async {
    return await db.deleteMessageReactionByUserAndEmoji(
      messageId,
      userId,
      emoji,
    );
  }
}
