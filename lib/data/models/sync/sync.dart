import 'package:freezed_annotation/freezed_annotation.dart';

part 'sync.freezed.dart';
part 'sync.g.dart';

@freezed
sealed class Sync with _$Sync {
  const factory Sync({
    required int id,
    required String name,
    required DateTime lastSync,
    required bool isSyned,
    required String status,
  }) = _Sync;

  factory Sync.fromJson(Map<String, dynamic> json) => _$SyncFromJson(json);
}
