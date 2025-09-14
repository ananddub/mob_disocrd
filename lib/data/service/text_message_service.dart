import 'package:mob_disocrd/data/models/text_message/text_message.dart';
import 'package:mob_disocrd/data/repository/local/tables.dart';

class TextMessageService {
  static final _instance = TextMessageService._internal();
  factory TextMessageService() => _instance;
  TextMessageService._internal();

  Future<int?> createTextMessage(TextMessage textMessage) async {
    return await Tables.textMessage.create(textMessage.toJson());
  }

  Future<List<TextMessage>> getAllTextMessages() async {
    final result = await Tables.textMessage.getAll();
    return result?.map((json) => TextMessage.fromJson(json)).toList() ?? [];
  }

  Future<TextMessage?> getTextMessageById(int id) async {
    final result = await Tables.textMessage.getById(id);
    return result != null ? TextMessage.fromJson(result) : null;
  }

  Future<int?> updateTextMessage(int id, TextMessage textMessage) async {
    return await Tables.textMessage.update(id, textMessage.toJson());
  }

  Future<int?> deleteTextMessage(int id) async {
    return await Tables.textMessage.delete(id);
  }
}
