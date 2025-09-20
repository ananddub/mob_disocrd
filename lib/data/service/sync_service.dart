import 'package:mob_disocrd/data/models/sync/sync.dart';
import 'package:mob_disocrd/data/repository/local/tables.dart';

class SyncService {
  static final _instance = SyncService._internal();
  factory SyncService() => _instance;
  SyncService._internal();

  Future<int?> createSync(Sync sync) async {
    return await Tables.sync.create(sync.toJson());
  }

  Stream<List<Sync>> getAllSyncs() async* {
    await for (final result in Tables.sync.getAll()) {
    yield result.map((json) => Sync.fromJson(json)).toList(); }
  }

  Stream<Sync?> getSyncById(int id) async* {
    await for (final result in Tables.sync.getById(id)) {
    yield result != null ? Sync.fromJson(result) : null; }
  }

  Future<int?> updateSync(int id, Sync sync) async {
    return await Tables.sync.update(id, sync.toJson());
  }

  Future<int?> deleteSync(int id) async {
    return await Tables.sync.delete(id);
  }
}
