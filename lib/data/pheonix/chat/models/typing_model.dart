class TypingPayload {
  final int userId;
  final int channelId;
  final bool isTyping;

  TypingPayload({
    required this.userId,
    required this.channelId,
    required this.isTyping,
  });

  Map<String, dynamic> toJson() {
    return {
      'user_id': userId,
      'channel_id': channelId,
      'is_typing': isTyping,
    };
  }

  factory TypingPayload.fromJson(Map<String, dynamic> json) {
    return TypingPayload(
      userId: json['user_id'] ?? 0,
      channelId: json['channel_id'] ?? 0,
      isTyping: json['is_typing'] ?? false,
    );
  }
}
