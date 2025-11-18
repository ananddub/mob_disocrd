class MessagePayload {
  final String id;
  final int receiverId;
  final int senderId;
  final String content;
  final int? replyToMessageId;
  final int isEdited;
  final int isDeleted;
  final int isSystem;
  final int isRead;
  final String? timestamp;

  MessagePayload({
    required this.id,
    required this.receiverId,
    required this.senderId,
    required this.content,
    this.replyToMessageId,
    this.isEdited = 0,
    this.isDeleted = 0,
    this.isSystem = 0,
    this.isRead = 0,
    this.timestamp,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'receiver_id': receiverId,
      'sender_id': senderId,
      'content': content,
      'reply_to_message_id': replyToMessageId,
      'is_edited': isEdited,
      'is_deleted': isDeleted,
      'is_system': isSystem,
      'is_read': isRead,
      if (timestamp != null) 'timestamp': timestamp,
    };
  }

  factory MessagePayload.fromJson(Map<String, dynamic> json) {
    return MessagePayload(
      id: json['id']?.toString() ?? '',
      receiverId: json['receiver_id'] ?? 0,
      senderId: json['sender_id'] ?? 0,
      content: json['content']?.toString() ?? '',
      replyToMessageId: json['reply_to_message_id'],
      isEdited: json['is_edited'] ?? 0,
      isDeleted: json['is_deleted'] ?? 0,
      isSystem: json['is_system'] ?? 0,
      isRead: json['is_read'] ?? 0,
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
  final String messageId;

  DeleteMessagePayload({required this.messageId});

  Map<String, dynamic> toJson() => {'message_id': messageId};

  factory DeleteMessagePayload.fromJson(Map<String, dynamic> json) {
    return DeleteMessagePayload(
      messageId: json['message_id']?.toString() ?? '',
    );
  }
}

class EditMessagePayload {
  final String messageId;
  final String content;

  EditMessagePayload({required this.messageId, required this.content});

  Map<String, dynamic> toJson() => {
    'message_id': messageId,
    'content': content,
  };

  factory EditMessagePayload.fromJson(Map<String, dynamic> json) {
    return EditMessagePayload(
      messageId: json['message_id']?.toString() ?? '',
      content: json['content']?.toString() ?? '',
    );
  }
}
