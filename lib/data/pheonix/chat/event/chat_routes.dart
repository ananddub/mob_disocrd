import 'package:mob_disocrd/data/pheonix/chat/constants/chat_constants.dart';
import 'package:mob_disocrd/data/pheonix/chat/controllers/chat_controller.dart';
import 'package:mob_disocrd/data/pheonix/connection/channel.dart';

class ChatEvent {
  SocketChannel? channel;
  final ChatController _controller = ChatController();
  ChatEvent(this.channel);
  void init() {
    channel!.on(ChatEventType.addAttachment, _controller.addReaction);
    channel!.on(ChatEventType.removeAttachment, _controller.removeReaction);
    channel!.on(ChatEventType.newMessage, _controller.newMessage);
    channel!.on(ChatEventType.deleteMessage, _controller.deleteMessage);
    channel!.on(ChatEventType.editMessage, _controller.editMessage);
    channel!.on(ChatEventType.addReaction, _controller.addReaction);
    channel!.on(ChatEventType.removeReaction, _controller.removeReaction);
    channel!.on(ChatEventType.typing, _controller.typing);
    channel!.on(ChatEventType.stopTyping, _controller.stopTyping);
  }
}
