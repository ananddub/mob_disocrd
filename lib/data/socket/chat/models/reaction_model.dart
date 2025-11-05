/// Reaction model matching JSON schema directly

class ReactionPayload {
  final String message_id;
  final int user_id;
  final String emoji;

  ReactionPayload({
    required this.message_id,
    required this.user_id,
    required this.emoji,
  });

  Map<String, dynamic> toJson() {
    return {
      'message_id': message_id,
      'user_id': user_id,
      'emoji': emoji,
    };
  }

  factory ReactionPayload.fromJson(Map<String, dynamic> json) {
    return ReactionPayload(
      message_id: json['message_id']?.toString() ?? '',
      user_id: json['user_id'] ?? 0,
      emoji: json['emoji']?.toString() ?? '',
    );
  }
}
