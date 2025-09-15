import 'package:mob_disocrd/data/models/text_channel/text_channel.dart';
import 'package:mob_disocrd/data/repository/local/tables.dart';

class TextChannelService {
  static final _instance = TextChannelService._internal();
  factory TextChannelService() => _instance;
  TextChannelService._internal();

  Future<int?> createTextChannel(TextChannel textChannel) async {
    return await Tables.textChannel.create(textChannel.toJson());
  }

  Future<List<TextChannel>> getAllTextChannels() async {
    final result = await Tables.textChannel.getAll();
    return result?.map((json) => TextChannel.fromJson(json)).toList() ?? [];
  }

  Future<List<TextChannel>?> getTextChannelById(int id) async {
    final result = await Tables.textChannel.getById(id);
    return result?.map((json) => TextChannel.fromJson(json)).toList();
  }

  Future<int?> updateTextChannel(int id, TextChannel textChannel) async {
    return await Tables.textChannel.update(id, textChannel.toJson());
  }

  Future<int?> deleteTextChannel(int id) async {
    return await Tables.textChannel.delete(id);
  }
}
