import 'package:freezed_annotation/freezed_annotation.dart';

part 'channel_member.freezed.dart';
part 'channel_member.g.dart';

@freezed
sealed class ChannelMember with _$ChannelMember {
  const factory ChannelMember({
    required int id,
    required int channelId,
    required int userId,
    required String role,
    required DateTime joinedAt,
  }) = _ChannelMember;

  factory ChannelMember.fromJson(Map<String, dynamic> json) =>
      _$ChannelMemberFromJson(json);
}
