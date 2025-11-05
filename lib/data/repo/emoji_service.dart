import 'package:drift/drift.dart';
import 'package:mob_disocrd/data/database/database.dart';
import 'package:mob_disocrd/main.dart';

class EmojiService {
  static final _instance = EmojiService._internal();
  factory EmojiService() => _instance;
  EmojiService._internal();

  Future<EmojiData> createEmoji({
    required int serverId,
    required String name,
    required String imageUrl,
    int? creatorId,
    bool requireColons = true,
    bool managed = false,
    bool animated = false,
    bool available = true,
  }) async {
    final result = await db.createEmoji(
      serverId,
      name,
      imageUrl,
      creatorId,
      requireColons,
      managed,
      animated,
      available,
    );
    return result.first;
  }

  Selectable<EmojiData> getAllEmojis() {
    return db.getAllEmojis();
  }

  Selectable<EmojiData> getEmojisByServerId(int serverId) {
    return db.getEmojisByServerId(serverId);
  }

  Selectable<EmojiData?> getEmojiById(int id) {
    return db.getEmojiById(id);
  }

  Selectable<EmojiData?> getEmojiByName({
    required String name,
    required int serverId,
  }) {
    return db.getEmojiByName(name, serverId);
  }

  Future<int> updateEmoji({
    required int id,
    required String name,
    required String imageUrl,
    required bool requireColons,
    required bool available,
  }) async {
    return await db.updateEmoji(name, imageUrl, requireColons, available, id);
  }

  Future<int> deleteEmoji(int id) async {
    return await db.deleteEmoji(id);
  }

  Future<int> softDeleteEmoji(int id) async {
    return await db.softDeleteEmoji(id);
  }
}
