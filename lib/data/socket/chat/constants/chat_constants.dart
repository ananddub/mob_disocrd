/// Chat socket event type constants
class ChatEventType {
  ChatEventType._();

  // Message events
  static const String newMessage = "new:msg";
  static const String sendMessage = "send:msg";
  static const String deleteMessage = "delete:msg";
  static const String editMessage = "edit:msg";

  // Reaction events
  static const String addReaction = "add:reaction";
  static const String removeReaction = "remove:reaction";

  // Typing events
  static const String typing = "start:typing";
  static const String stopTyping = "stop:typing";

  // Attachment events
  static const String addAttachment = "add:attachment";
  static const String removeAttachment = "remove:attachment";
}

/// Message status constants
class MessageStatus {
  MessageStatus._();

  static const int pending = 0;
  static const int delivered = 1;
  static const int read = 2;
  static const int failed = 3;
}

/// Boolean integer constants for API
class BoolInt {
  BoolInt._();

  static const int false_ = 0;
  static const int true_ = 1;

  static int fromBool(bool value) => value ? true_ : false_;
  static bool toBool(int value) => value != 0;
}
