import 'package:mob_disocrd/data/models/message/message.dart';
import 'package:mob_disocrd/data/repository/local/tables.dart';

class MessageService {
  static final _instance = MessageService._internal();
  factory MessageService() => _instance;
  MessageService._internal();

  Future<int?> createMessage(MessageModel message) async {
    return await Tables.message.create(message.toJson());
  }

  Stream<List<MessageModel>> getAllMessages() async* {
    await for (final result in Tables.message.getAll()) {
    yield result.map((json) => MessageModel.fromJson(json)).toList(); }
  }

  Stream<List<MessageModel>> getMessageByUserId(int id) async* {
    await for (final result in Tables.message.getUserById(id)) {
      yield result.map((x) => MessageModel.fromJson(x)).toList();
    }
  }

  Future<int?> updateMessage(int id, MessageModel message) async {
    return await Tables.message.update(id, message.toJson());
  }

  Future<int?> deleteMessage(int id) async {
    return await Tables.message.delete(id);
  }
}
