import 'package:flutter/widgets.dart';
import 'package:mob_disocrd/data/socket/chat/constants/chat_constants.dart';
import 'package:mob_disocrd/data/socket/chat/controllers/chat_controller.dart';
import 'package:phoenix_wings/phoenix_wings.dart';

/// Simple event handler for chat socket
class ChatEventHandler {
  final controller = ChatController();
  /// Initialize and setup all listeners
  Future<void> init(PhoenixChannel channel) async {
    await controller.init();

    // Setup all socket listeners
    channel.on(ChatEventType.newMessage, (data, event, ref) {
      if (data != null) controller.onNewMessage(data);
    });

    channel.on(ChatEventType.deleteMessage, (data, event, ref) {
      if (data != null) controller.onDeleteMessage(data);
    });

    channel.on(ChatEventType.editMessage, (data, event, ref) {
      if (data != null) controller.onEditMessage(data);
    });

    channel.on(ChatEventType.addReaction, (data, event, ref) {
      if (data != null) controller.onAddReaction(data);
    });

    channel.on(ChatEventType.removeReaction, (data, event, ref) {
      if (data != null) controller.onRemoveReaction(data);
    });

    channel.on(ChatEventType.typing, (data, event, ref) {
      if (data != null) controller.onTyping(data);
    });

    channel.on(ChatEventType.stopTyping, (data, event, ref) {
      if (data != null) controller.onStopTyping(data);
    });

    channel.on(ChatEventType.addAttachment, (data, event, ref) {
      if (data != null) controller.onAddAttachment(data);
    });

    channel.on(ChatEventType.removeAttachment, (data, event, ref) {
      if (data != null) controller.onRemoveAttachment(data);
    });

    debugPrint('ChatEventHandler: All listeners setup');
  }
  dispose() {
    controller.dispose();
  }
}
