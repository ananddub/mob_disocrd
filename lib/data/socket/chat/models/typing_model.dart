/// Typing model matching JSON schema directly

class TypingPayload {
  final int user_id;
  final int channel_id;
  final bool is_typing;

  TypingPayload({
    required this.user_id,
    required this.channel_id,
    required this.is_typing,
  });

  Map<String, dynamic> toJson() {
    return {
      'user_id': user_id,
      'channel_id': channel_id,
      'is_typing': is_typing,
    };
  }

  factory TypingPayload.fromJson(Map<String, dynamic> json) {
    return TypingPayload(
      user_id: json['user_id'] ?? 0,
      channel_id: json['channel_id'] ?? 0,
      is_typing: json['is_typing'] ?? false,
    );
  }
}
