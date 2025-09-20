import 'package:mob_disocrd/data/models/text_message/text_message.dart';
import 'package:mob_disocrd/data/repository/local/tables.dart';

class TextMessageService {
  static final _instance = TextMessageService._internal();
  factory TextMessageService() => _instance;
  TextMessageService._internal();

  Future<int?> createTextMessage(TextMessage textMessage) async {
    return await Tables.textMessage.create(textMessage.toJson());
  }

  Stream<List<TextMessage>> getAllTextMessages() async* {
    await for (final result in Tables.textMessage.getAll()) {
    yield result.map((json) => TextMessage.fromJson(json)).toList(); }
  }

  Stream<TextMessage?> getTextMessageById(int id) async* {
    await for (final result in Tables.textMessage.getById(id)) {
    yield result != null ? TextMessage.fromJson(result) : null; }
  }

  Future<int?> updateTextMessage(int id, TextMessage textMessage) async {
    return await Tables.textMessage.update(id, textMessage.toJson());
  }

  Future<int?> deleteTextMessage(int id) async {
    return await Tables.textMessage.delete(id);
  }
}
