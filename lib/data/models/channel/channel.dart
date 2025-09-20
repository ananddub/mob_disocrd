import 'package:freezed_annotation/freezed_annotation.dart';

part 'channel.freezed.dart';
part 'channel.g.dart';

@freezed
sealed class Channel with _$Channel {
  const factory Channel({
    required int id,
    required String unique_id,
    required String name,
    String? pic,
    String? description,
    required int position,
    int? group_id,
    required DateTime created_at,
    required DateTime updated_at,
  }) = _Channel;

  factory Channel.fromJson(Map<String, dynamic> json) =>
      _$ChannelFromJson(json);
}
