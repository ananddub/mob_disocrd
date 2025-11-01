import 'package:drift/drift.dart';
import 'package:mob_disocrd/data/database/database.dart';
import 'package:mob_disocrd/main.dart';

class MessageService {
  static final _instance = MessageService._internal();
  factory MessageService() => _instance;
  MessageService._internal();

  Future<int> createMessage(
    String id,
    int? channelId,
    int? reciverId,
    int senderId,
    int? replyToMessageId,
    String content,
    String messageType,
    bool isRead,
    bool isDelivered,
    bool isEdited,
    bool isPinned,
    bool mentionEveryone,
  ) async {
    return await db.createMessage(
      id,
      channelId,
      reciverId,
      senderId,
      replyToMessageId,
      content,
      messageType,
      isRead,
      isDelivered,
      isEdited,
      isPinned,
      mentionEveryone,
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

  Selectable<MessageData> getMainUserMessagesUndelivered() {
    return db.getMessageMainUndeliverd();
  }

  Future<void> updateMessageDeliveryStatus(String id, bool isDelivered) async {
    await db.updateMesageDeliveryById(isDelivered, id);
  }
  Future<void> markAllMessagesAsRead(int id) async {
    final count = await db.getMessageIsReadByIdCount(id).getSingle();
    if (count == 0) {
      return;
    }
    await db.updateMessageReadById(true, id);
  }

  Future<void> markAllMessagesAsUnRead(int id) async {
    await db.updateMessageReadById(false, id);
  }

  Future<void> updateMessageReadStatus(int id, bool isRead) async {
    await db.updateMessageReadById(isRead, id);
  }

  Future<int> deleteMessage(String id) async {
    return await db.deleteMessageById(id);
  }
}
