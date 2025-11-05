/// Message models matching JSON schema directly

class MessagePayload {
  final String id;
  final int receiver_id;
  final int sender_id;
  final String content;
  final int? reply_to_message_id;
  final int is_edited;
  final int is_deleted;
  final int is_system;
  final int isRead;
  final String? timestamp;

  MessagePayload({
    required this.id,
    required this.receiver_id,
    required this.sender_id,
    required this.content,
    this.reply_to_message_id,
    this.is_edited = 0,
    this.is_deleted = 0,
    this.is_system = 0,
    this.isRead = 0,
    this.timestamp,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'receiver_id': receiver_id,
      'sender_id': sender_id,
      'content': content,
      'reply_to_message_id': reply_to_message_id,
      'is_edited': is_edited,
      'is_deleted': is_deleted,
      'is_system': is_system,
      'isRead': isRead,
      if (timestamp != null) 'timestamp': timestamp,
    };
  }

  factory MessagePayload.fromJson(Map<String, dynamic> json) {
    return MessagePayload(
      id: json['id']?.toString() ?? '',
      receiver_id: json['receiver_id'] ?? 0,
      sender_id: json['sender_id'] ?? 0,
      content: json['content']?.toString() ?? '',
      reply_to_message_id: json['reply_to_message_id'],
      is_edited: json['is_edited'] ?? 0,
      is_deleted: json['is_deleted'] ?? 0,
      is_system: json['is_system'] ?? 0,
      isRead: json['isRead'] ?? 0,
      timestamp: json['timestamp']?.toString(),
    );
  }

  /// Parse from socket payload (nested structure)
  static MessagePayload? fromSocketPayload(dynamic payload) {
    final data = Map<String, dynamic>.from(payload ?? {});
    final message = Map<String, dynamic>.from(data['message'] ?? {});
    return MessagePayload.fromJson(message);
  }
}

class DeleteMessagePayload {
  final String message_id;

  DeleteMessagePayload({required this.message_id});

  Map<String, dynamic> toJson() => {'message_id': message_id};

  factory DeleteMessagePayload.fromJson(Map<String, dynamic> json) {
    return DeleteMessagePayload(message_id: json['message_id']?.toString() ?? '');
  }
}

class EditMessagePayload {
  final String message_id;
  final String content;

  EditMessagePayload({required this.message_id, required this.content});

  Map<String, dynamic> toJson() => {'message_id': message_id, 'content': content};

  factory EditMessagePayload.fromJson(Map<String, dynamic> json) {
    return EditMessagePayload(
      message_id: json['message_id']?.toString() ?? '',
      content: json['content']?.toString() ?? '',
    );
  }
}
