import 'package:mob_disocrd/data/models/text_group/text_group.dart';
import 'package:mob_disocrd/data/repository/local/tables.dart';

class TextGroupService {
  static final _instance = TextGroupService._internal();
  factory TextGroupService() => _instance;
  TextGroupService._internal();

  Future<int?> createTextChannel(TextGroup textChannel) async {
    return await Tables.textGroup.create(textChannel.toJson());
  }

  Stream<List<TextGroup>> getAllTextGroups() async* {
    await for (final result in Tables.textGroup.getAll()) {
    yield result.map((json) => TextGroup.fromJson(json)).toList();
    }
  }

  Stream<TextGroup?> getTextGroupById(int id) async* {
    await for (final result in Tables.textGroup.getById(id)) {
      yield result != null ? TextGroup.fromJson(result) : null;
    }
  }

  Future<int?> updateTextGroup(int id, TextGroup textGroup) async {
    return await Tables.textGroup.update(id, textGroup.toJson());
  }

  Future<int?> deleteTextGroup(int id) async {
    return await Tables.textGroup.delete(id);
  }
}
