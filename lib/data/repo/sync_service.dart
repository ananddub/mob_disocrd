import 'package:mob_disocrd/data/database/database.dart';
import 'package:mob_disocrd/main.dart';

class SyncService {
  static final _instance = SyncService._internal();
  factory SyncService() => _instance;
  SyncService._internal();

  Future<SyncData> createSync(
    String name,
    double lastSync,
    bool isSyned,
    String status,
  ) async {
    final result = await db.createSync(name, lastSync, isSyned, status);
    return result.first;
  }

  Stream<List<SyncData>> getAllSyncs() {
    return db.getAllSyncs().watch();
  }

  Stream<SyncData?> getSyncById(int id) {
    return db.getSyncById(id).watchSingleOrNull();
  }

  Future<bool> updateSync(
    String name,
    double lastSync,
    bool isSyned,
    String status,
    int id,
  ) async {
    return await db.updateSync(name, lastSync, isSyned, status, id) > 0;
  }

  Future<int> deleteSync(int id) async {
    return await db.deleteSync(id);
  }
}
