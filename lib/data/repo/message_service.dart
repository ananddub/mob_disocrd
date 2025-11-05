import 'package:drift/drift.dart';
import 'package:mob_disocrd/data/database/database.dart';
import 'package:mob_disocrd/main.dart';

class MessageService {
  static final _instance = MessageService._internal();
  factory MessageService() => _instance;
  MessageService._internal();

  Future<MessageData> createMessage(
{
    required String id,
    required int? channelId,
    required int? reciverId,
    required int senderId,
    required int? replyToMessageId,
    required String content,
    required String messageType,
    required bool isRead,
    required bool isDelivered,
    required bool isEdited,
    required bool isPinned,
    required bool mentionEveryone,
}
  ) async {
    final value =  await db.createMessage(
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
    return value.first;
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
