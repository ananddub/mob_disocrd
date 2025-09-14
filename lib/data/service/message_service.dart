import 'package:mob_disocrd/data/models/message/message.dart';
import 'package:mob_disocrd/data/repository/local/tables.dart';

class MessageService {
  static final _instance = MessageService._internal();
  factory MessageService() => _instance;
  MessageService._internal();

  Future<int?> createMessage(Message message) async {
    return await Tables.message.create(message.toJson());
  }

  Future<List<Message>> getAllMessages() async {
    final result = await Tables.message.getAll();
    return result?.map((json) => Message.fromJson(json)).toList() ?? [];
  }

  Future<Message?> getMessageById(int id) async {
    final result = await Tables.message.getById(id);
    return result != null ? Message.fromJson(result) : null;
  }

  Future<int?> updateMessage(int id, Message message) async {
    return await Tables.message.update(id, message.toJson());
  }

  Future<int?> deleteMessage(int id) async {
    return await Tables.message.delete(id);
  }
}
