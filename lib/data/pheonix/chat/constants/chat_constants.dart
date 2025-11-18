class ChatEventType {
  static const String newMessage = "new:msg";
  static const String sendMessage = "send:msg";
  static const String deleteMessage = "delete:msg";
  static const String editMessage = "edit:msg";
  static const String addReaction = "add:reaction";
  static const String removeReaction = "remove:reaction";
  static const String typing = "start:typing";
  static const String stopTyping = "stop:typing";
  static const String addAttachment = "add:attachment";
  static const String removeAttachment = "remove:attachment";
}

class MessageStatus {
  static const int pending = 0;
  static const int delivered = 1;
  static const int read = 2;
  static const int failed = 3;
}

class BoolInt {
  static const int false_ = 0;
  static const int true_ = 1;
  static int fromBool(bool value) => value ? true_ : false_;
  static bool toBool(int value) => value != 0;
}

class ChatChannel {}
