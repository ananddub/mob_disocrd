import 'package:mob_disocrd/data/models/text_group/text_group.dart';
import 'package:mob_disocrd/data/repository/local/tables.dart';

class TextGroupService {
  static final _instance = TextGroupService._internal();
  factory TextGroupService() => _instance;
  TextGroupService._internal();

  Future<int?> createTextChannel(TextGroup textChannel) async {
    return await Tables.textGroup.create(textChannel.toJson());
  }

  Future<List<TextGroup>> getAllTextGroups() async {
    final result = await Tables.textGroup.getAll();
    return result?.map((json) => TextGroup.fromJson(json)).toList() ?? [];
  }

  Future<List<TextGroup>?> getTextGroupById(int id) async {
    final result = await Tables.textGroup.getById(id);
    return result?.map((json) => TextGroup.fromJson(json)).toList();
  }

  Future<int?> updateTextGroup(int id, TextGroup textGroup) async {
    return await Tables.textGroup.update(id, textGroup.toJson());
  }

  Future<int?> deleteTextGroup(int id) async {
    return await Tables.textGroup.delete(id);
  }
}
