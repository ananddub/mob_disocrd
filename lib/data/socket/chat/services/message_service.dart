import 'package:mob_disocrd/data/repo/tables.dart';
import 'package:mob_disocrd/data/socket/chat/chat_socket.dart';
import 'package:mob_disocrd/data/socket/chat/constants/chat_constants.dart';

/// Professional message service for chat operations
class ChatMessageService {
  ChatMessageService._();
  static final ChatMessageService _instance = ChatMessageService._();
  static ChatMessageService get instance => _instance;

  /// Send a new message
  Future<void> sendMessage(
    String content,
    int friendId, {
    int? replyToMessageId,
  }) async {
    final mainUser = await Tables.user.getMainUser().getSingleOrNull();
    if (mainUser == null) return;

    final messageId = DateTime.now().millisecondsSinceEpoch.toString();
    final messageData = await Tables.message.createMessage(
      id: messageId,
      channelId: null,
      reciverId: friendId,
      senderId: mainUser.id,
      replyToMessageId: replyToMessageId,
      content: content,
      messageType: 'text',
      isRead: false,
      isDelivered: false,
      isEdited: false,
      isPinned: false,
      mentionEveryone: false,
    );

    ChatSocket.push(ChatEventType.sendMessage, messageData.toJson());
  }

  /// Mark message as delivered
  Future<void> markAsDelivered(String messageId) async {
    await Tables.message.updateMessageDeliveryStatus( messageId, true);
  }

  /// Mark messages as read
  Future<void> markAsRead(int senderId) async {
    await Tables.message.updateMessageReadStatus( senderId, true);
  }
}
