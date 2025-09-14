import 'package:freezed_annotation/freezed_annotation.dart';

part 'text_channel.freezed.dart';
part 'text_channel.g.dart';

@freezed
sealed class TextChannel with _$TextChannel {
  const factory TextChannel({
    required int id,
    required int channelId,
    String? topic,
    @Default(false) bool isArchived,
    DateTime? archivedAt,
    required DateTime createdAt,
  }) = _TextChannel;

  factory TextChannel.fromJson(Map<String, dynamic> json) =>
      _$TextChannelFromJson(json);
}
