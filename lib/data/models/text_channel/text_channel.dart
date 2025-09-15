import 'package:freezed_annotation/freezed_annotation.dart';

part 'text_channel.freezed.dart';
part 'text_channel.g.dart';

// id serial primary key,
//             channel_id int not null references channel on delete cascade,
//             topic       varchar(100),
//             isArchived  boolean default false not null,
//             archived_at timestamp,
//             created_at  timestamp default current_timestamp not null
@freezed
sealed class TextChannel with _$TextChannel {
  const factory TextChannel({
    int? id,
    required int group_id,
    String? topic,
    @Default(0) int isArchived,
    DateTime? archived_at,
    required DateTime created_at,
  }) = _TextChannel;

  factory TextChannel.fromJson(Map<String, dynamic> json) =>
      _$TextChannelFromJson(json);
}
