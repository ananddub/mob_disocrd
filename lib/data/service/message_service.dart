import 'package:drift/drift.dart';
import 'package:mob_disocrd/data/database/database.dart';
import 'package:mob_disocrd/main.dart';

class MessageService {
  static final _instance = MessageService._internal();
  factory MessageService() => _instance;
  MessageService._internal();

  Future<int> createMessage(
    int userId,
    int senderId,
    int? replyToMessageId,
    String content,
    bool isRead,
  ) async {
    return await db.createMessage(
      userId,
      senderId,
      replyToMessageId,
      content,
      isRead == 1,
    );
  }

  Selectable<MessageData> getAllMessages() {
    return db.getMessagesAll();
  }

  Selectable<MessageData?> getMessageByUserId(int userId) {
    return db.getMessageByUserId(userId);
  }

  Selectable<GetMessageUnreadTotalResult?> getUnReadTotal() {
    return db.getMessageUnreadTotal();
  }

  Future<void> markAllMessagesAsRead(int userId) async {
    await db.updateMessageReadById(userId);
  }

  Future<bool> updateMessageReadStatus(int id, bool isRead) async {
    return await db.updateMessageReadStatus(isRead, id) > 0;
  }

  Future<int> deleteMessage(int id) async {
    return await db.deleteMessageById(id);
  }
}
