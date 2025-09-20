import 'package:mob_disocrd/data/models/message/message.dart';
import 'package:mob_disocrd/data/repository/local/tables.dart';

class MessageService {
  static final _instance = MessageService._internal();
  factory MessageService() => _instance;
  MessageService._internal();

  Future<int?> createMessage(MessageModel message) async {
    return await Tables.message.create(message.toJson());
  }

  Future<List<MessageModel>> getAllMessages() async {
    final result = await Tables.message.getAll();
    return result?.map((json) => MessageModel.fromJson(json)).toList() ?? [];
  }

  Future<List<MessageModel>?> getMessageByUserId(int id) async {
    final result = await Tables.message.getUserById(id);
    return result?.map((x) => MessageModel.fromJson(x)).toList();
  }

  Future<int?> updateMessage(int id, MessageModel message) async {
    return await Tables.message.update(id, message.toJson());
  }

  Future<int?> deleteMessage(int id) async {
    return await Tables.message.delete(id);
  }
}
