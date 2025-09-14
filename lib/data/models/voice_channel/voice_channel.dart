import 'package:freezed_annotation/freezed_annotation.dart';

part 'voice_channel.freezed.dart';
part 'voice_channel.g.dart';

@freezed
sealed class VoiceChannel with _$VoiceChannel {
  const factory VoiceChannel({
    required int id,
    required int channelId,
    @Default(false) bool isActive,
    DateTime? startedAt,
    DateTime? endedAt,
    required DateTime createdAt,
  }) = _VoiceChannel;

  factory VoiceChannel.fromJson(Map<String, dynamic> json) =>
      _$VoiceChannelFromJson(json);
}
