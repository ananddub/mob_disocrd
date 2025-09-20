import 'package:freezed_annotation/freezed_annotation.dart';

part 'message.freezed.dart';
part 'message.g.dart';

// create table main.message
// (
//     id                  serial primary key,
//     user_id             int                                 not null references main.user on delete cascade,
//     sender_id           int                                 not null references main.user on delete cascade,
//     reply_to_message_id int references main.message on delete set null,
//     content             text                                not null,
//     isRead              boolean   default false             not null,
//     created_at          timestamp default current_timestamp not null
// );

@freezed
sealed class MessageModel with _$MessageModel {
  const factory MessageModel({
    required int id,
    required int user_id,
    required int sender_id,
    int? reply_to_message_id,
    required String content,
    @Default(0) int isRead,
    required DateTime created_at,
  }) = _MessageModel;

  factory MessageModel.fromJson(Map<String, dynamic> json) =>
      _$MessageModelFromJson(json);
}
