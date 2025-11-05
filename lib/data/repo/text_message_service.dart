import 'package:mob_disocrd/data/database/database.dart';
import 'package:mob_disocrd/main.dart';

class TextMessageService {
  static final _instance = TextMessageService._internal();
  factory TextMessageService() => _instance;
  TextMessageService._internal();

  Future<TextMessageData> createTextMessage(
    int textChannelId,
    int senderId,
    int? replyToMessageId,
    String content,
    int sentAt,
    bool isEdited,
  ) async {
    final result = await db.createTextMessage(
      textChannelId,
      senderId,
      replyToMessageId,
      content,
      sentAt,
      isEdited,
    );
    return result.first;
  }

  Stream<List<TextMessageData>> getAllTextMessages() {
    return db.getAllTextMessages().watch();
  }

  Stream<TextMessageData?> getTextMessageById(int id) {
    return db.getTextMessageById(id).watchSingleOrNull();
  }

  Future<bool> updateTextMessage(int id, String content, bool isEdited) async {
    return await db.updateTextMessage(content, isEdited, id) > 0;
  }

  Future<int> deleteTextMessage(int id) async {
    return await db.deleteTextMessage(id);
  }
}
