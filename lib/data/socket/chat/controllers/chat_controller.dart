import 'package:flutter/widgets.dart';
import 'package:mob_disocrd/data/database/database.dart';
import 'package:mob_disocrd/data/socket/chat/models/message_model.dart';
import 'package:mob_disocrd/data/socket/chat/models/reaction_model.dart';
import 'package:mob_disocrd/data/socket/chat/models/attachment_model.dart';
import 'package:mob_disocrd/data/socket/chat/models/typing_model.dart';
import 'package:mob_disocrd/data/socket/chat/services/chat_service.dart';
import 'package:rxdart/rxdart.dart';

/// Controller layer for chat operations
class ChatController {
  final _service = ChatService();

  bool _initialized = false;
  bool get isInitialized => _initialized;

  /// Initialize controller
  Future<void> init() async {
    if (_initialized) return;
    await _service.init();
    _initialized = true;
  }

  /// Get main user
  Future<UserData?> getMainUser() async {
    return await _service.getMainUser();
  }

  /// Watch main user changes
  Stream<UserData?> watchMainUser() {
    return _service.watchMainUser();
  }

  /// Watch undelivered messages
  Stream<List<MessageData>> watchUndeliveredMessages() {
    return _service.watchUndeliveredMessages();
  }

  /// Mark message as delivered
  Future<void> markMessageAsDelivered(String messageId) async {
    await _service.markMessageAsDelivered(messageId);
  }

  /// Get user data with friends
  Future<({UserData user, List<FreindData> friends})?> getUserDataWithFriends() async {
    return await _service.getUserDataWithFriends();
  }

  /// Create outgoing message
  Future<MessagePayload?> createOutgoingMessage({
    required String content,
    required int friendId,
    int? replyToMessageId,
  }) async {
    return await _service.createOutgoingMessage(
      content: content,
      friendId: friendId,
      replyToMessageId: replyToMessageId,
    );
  }

  /// Handle new incoming message
  Future<void> onNewMessage(dynamic payload) async {
    final messagePayload = MessagePayload.fromSocketPayload(payload);
    if (messagePayload == null) return;

    // Parse user data from payload
    final data = Map<String, dynamic>.from(payload ?? {});
    final userMap = Map<String, dynamic>.from(data['user'] ?? {});
    // Create UserData model from map
    final userData = UserData.fromJson(userMap);

    await _service.createOrUpdateUser(userData);
    await _service.createMessage(messagePayload);
  }

  /// Handle message deletion
  Future<void> onDeleteMessage(dynamic payload) async {
    final deletePayload = DeleteMessagePayload.fromJson(payload);
    if (deletePayload != null) {
      await _service.deleteMessage(deletePayload);
    }
  }

  /// Handle message edit
  Future<void> onEditMessage(dynamic payload) async {
    final editPayload = EditMessagePayload.fromJson(payload);
    if (editPayload != null) {
      await _service.editMessage(editPayload);
    }
  }

  /// Handle reaction addition
  Future<void> onAddReaction(dynamic payload) async {
    final reactionPayload = ReactionPayload.fromJson(payload);
    await _service.addReaction(reactionPayload);
  }

  /// Handle reaction removal
  Future<void> onRemoveReaction(dynamic payload) async {
    final reactionPayload = ReactionPayload.fromJson(payload);
    await _service.removeReaction(reactionPayload);
  }

  /// Handle typing indicator
  void onTyping(dynamic payload) {
    final typingPayload = TypingPayload.fromJson(payload);
    _service.handleTyping(typingPayload);
  }

  /// Handle stop typing indicator
  void onStopTyping(dynamic payload) {
    final typingPayload = TypingPayload.fromJson(payload);
    _service.handleStopTyping(typingPayload);
  }

  /// Handle attachment addition
  Future<void> onAddAttachment(dynamic payload) async {
    final attachmentPayload = AttachmentPayload.fromJson(payload);
    await _service.addAttachment(attachmentPayload);
  }

  /// Handle attachment removal
  Future<void> onRemoveAttachment(dynamic payload) async {
    // final data = Map<String, dynamic>.from(payload ?? {});
    // final attachmentPayload = AttachmentPayload(
    //   messageId: data['message_id']?.toString() ?? '',
    //   attachmentId: data['attachment_id']?.toString() ?? '',
    //   attachmentUrl: '',
    //   attachmentType: '',
    // );
    // await _service.removeAttachment(attachmentPayload);
  }

  /// Dispose controller
  void dispose() => _initialized = false;
}
