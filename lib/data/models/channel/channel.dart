import 'package:freezed_annotation/freezed_annotation.dart';

part 'channel.freezed.dart';
part 'channel.g.dart';

@freezed
sealed class Channel with _$Channel {
  const factory Channel({
    required int id,
    required String uniqueId,
    required String name,
    String? pic,
    String? description,
    required bool isGroup,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _Channel;

  factory Channel.fromJson(Map<String, dynamic> json) =>
      _$ChannelFromJson(json);
}
