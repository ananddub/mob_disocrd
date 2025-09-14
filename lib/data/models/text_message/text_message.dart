import 'package:freezed_annotation/freezed_annotation.dart';

part 'text_message.freezed.dart';
part 'text_message.g.dart';

@freezed
sealed class TextMessage with _$TextMessage {
  const factory TextMessage({
    required int id,
    required int textChannelId,
    required int senderId,
    int? replyToMessageId,
    required String content,
    required DateTime sentAt,
    @Default(false) bool isEdited,
    required DateTime createdAt,
  }) = _TextMessage;

  factory TextMessage.fromJson(Map<String, dynamic> json) =>
      _$TextMessageFromJson(json);
}
