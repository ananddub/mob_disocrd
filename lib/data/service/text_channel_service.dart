import 'package:mob_disocrd/data/models/text_channel/text_channel.dart';
import 'package:mob_disocrd/data/repository/local/tables.dart';

class TextChannelService {
  static final _instance = TextChannelService._internal();
  factory TextChannelService() => _instance;
  TextChannelService._internal();

  Future<int?> createTextChannel(TextChannel textChannel) async {
    return await Tables.textChannel.create(textChannel.toJson());
  }

  Stream<List<TextChannel>> getAllTextChannels() async* {
    await for (final result in Tables.textChannel.getAll()) {
    yield result.map((json) => TextChannel.fromJson(json)).toList();
    }
  }

  Stream<TextChannel?> getTextChannelById(int id) async* {
    await for (final result in Tables.textChannel.getById(id)) {
      yield result != null ? TextChannel.fromJson(result) : null;
    }
  }

  Future<int?> updateTextChannel(int id, TextChannel textChannel) async {
    return await Tables.textChannel.update(id, textChannel.toJson());
  }

  Future<int?> deleteTextChannel(int id) async {
    return await Tables.textChannel.delete(id);
  }
}
