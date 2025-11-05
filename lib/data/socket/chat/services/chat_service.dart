import 'package:flutter/widgets.dart';
import 'package:mob_disocrd/data/database/database.dart';
import 'package:mob_disocrd/data/repo/tables.dart';
import 'package:mob_disocrd/data/socket/chat/models/message_model.dart';
import 'package:mob_disocrd/data/socket/chat/models/reaction_model.dart';
import 'package:mob_disocrd/data/socket/chat/models/attachment_model.dart';
import 'package:mob_disocrd/data/socket/chat/models/typing_model.dart';
import 'package:rxdart/rxdart.dart';
import 'package:uuid/uuid.dart';

/// Service layer for chat operations
class ChatService {
  final _userService = Tables.user;
  final _friendService = Tables.friend;
  final _messageService = Tables.message;
  final _uuid = const Uuid();

  bool _initialized = false;

  /// Initialize service
  Future<void> init() async {
    if (_initialized) return;
    _initialized = true;
    debugPrint('ChatService: Initialized');
  }

  /// Get the main user from database
  Future<UserData?> getMainUser() async {
    return await _userService.getMainUser().getSingleOrNull();
  }

  /// Watch main user changes
  Stream<UserData?> watchMainUser() {
    return _userService.getMainUser().watchSingleOrNull().distinctUnique();
  }

  /// Watch undelivered messages
  Stream<List<MessageData>> watchUndeliveredMessages() {
    return _messageService.getMainUserMessagesUndelivered().watch().distinctUnique();
  }

  /// Mark message as delivered
  Future<void> markMessageAsDelivered(String messageId) async {
    await _messageService.updateMessageDeliveryStatus(messageId, true);
  }

  /// Get user data with friends list
  Future<({UserData user, List<FreindData> friends})?> getUserDataWithFriends() async {
    final user = await getMainUser();
    if (user == null) return null;

    final friends = await _friendService.getFreindsOnly().get();
    final nonNullableFriends = friends.where((f) => f != null).cast<FreindData>().toList();

    return (user: user, friends: nonNullableFriends);
  }

  /// Create outgoing message payload
  Future<MessagePayload?> createOutgoingMessage({
    required String content,
    required int friendId,
    int? replyToMessageId,
  }) async {
    final mainUser = await getMainUser();
    if (mainUser == null) return null;

    // return MessagePayload(
    //   id: _uuid.v4(),
    //   receiverId: friendId,
    //   senderId: mainUser.id,
    //   content: content,
    //   replyToMessageId: replyToMessageId,
    //   isEdited: false,
    //   isDeleted: false,
    //   isSystem: false,
    //   isRead: false,
    // );
    return null;
  }

  /// Create or update user in database
  Future<void> createOrUpdateUser(UserData userData) async {
    await _userService.createUser(
      username: userData.username,
      email: userData.email,
      fullName: userData.fullName,
      profilePic: userData.profilePic,
      isMain: false,
      status: userData.status,
      bio: userData.bio,
      colorCode: userData.colorCode,
      backgroundColor: userData.backgroundColor,
      backgroundPic: userData.backgroundPic,
      id: userData.id,
    );
  }

  /// Create message in database
  Future<void> createMessage(MessagePayload messagePayload) async {
    // TODO: Implement when createMessage method is available in Tables.message
    debugPrint('Service: Message created ${messagePayload.id}');
  }

  /// Delete message
  Future<void> deleteMessage(DeleteMessagePayload payload) async {
    // TODO: Implement when method is available
    debugPrint('Service: Message deleted ');
  }

  /// Edit message
  Future<void> editMessage(EditMessagePayload payload) async {
    // TODO: Implement when method is available
    debugPrint('Service: Message edited ');
  }

  /// Add reaction to message
  Future<void> addReaction(ReactionPayload payload) async {
    // TODO: Implement when method is available
    debugPrint('Service: Reaction added ');
  }

  /// Remove reaction from message
  Future<void> removeReaction(ReactionPayload payload) async {
    // TODO: Implement when method is available
    debugPrint('Service: Reaction removed ');
  }

  /// Add attachment to message
  Future<void> addAttachment(AttachmentPayload payload) async {
    // TODO: Implement when method is available
    debugPrint('Service: Attachment added ');
  }

  /// Remove attachment from message
  Future<void> removeAttachment(AttachmentPayload payload) async {
    // TODO: Implement when method is available
    debugPrint('Service: Attachment removed ');
  }

  /// Handle typing indicator
  void handleTyping(TypingPayload payload) {
    // TODO: Emit to UI stream for typing indicator
    debugPrint('Service: User  typing');
  }

  /// Handle stop typing indicator
  void handleStopTyping(TypingPayload payload) {
    // TODO: Emit to UI stream to remove typing indicator
    debugPrint('Service: User  stopped typing');
  }

  /// Dispose service
  void dispose() {
    _initialized = false;
    debugPrint('ChatService: Disposed');
  }
}
