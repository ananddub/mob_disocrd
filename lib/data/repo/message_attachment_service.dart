import 'package:drift/drift.dart';
import 'package:mob_disocrd/data/database/database.dart';
import 'package:mob_disocrd/main.dart';

class MessageAttachmentService {
  static final _instance = MessageAttachmentService._internal();
  factory MessageAttachmentService() => _instance;
  MessageAttachmentService._internal();

  Future<MessageAttachmentData> createMessageAttachment({
    required String messageId,
    required String fileUrl,
    required String fileName,
    required String fileType,
    required int fileSize,
    int? width,
    int? height,
  }) async {
    final result = await db.createMessageAttachment(
      messageId,
      fileUrl,
      fileName,
      fileType,
      fileSize,
      width,
      height,
    );
    return result.first;
  }

  Selectable<MessageAttachmentData> getAllMessageAttachments() {
    return db.getAllMessageAttachments();
  }

  Selectable<MessageAttachmentData> getMessageAttachmentsByMessageId(
    String messageId,
  ) {
    return db.getMessageAttachmentsByMessageId(messageId);
  }

  Selectable<MessageAttachmentData?> getMessageAttachmentById(int id) {
    return db.getMessageAttachmentById(id);
  }

  Future<int> deleteMessageAttachment(int id) async {
    return await db.deleteMessageAttachment(id);
  }

  Future<int> softDeleteMessageAttachment(int id) async {
    return await db.softDeleteMessageAttachment(id);
  }
}
