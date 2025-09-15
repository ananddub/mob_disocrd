import 'package:freezed_annotation/freezed_annotation.dart';

part 'text_group.freezed.dart';
part 'text_group.g.dart';

@freezed
sealed class TextGroup with _$TextGroup {
  const factory TextGroup({
    int? id,
    required String channel_id,
    String? topic,
    required DateTime created_at,
  }) = _TextGroup;

  factory TextGroup.fromJson(Map<String, dynamic> json) =>
      _$TextGroupFromJson(json);
}
