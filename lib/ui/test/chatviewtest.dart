import 'package:flutter/material.dart';
import 'package:chatview/chatview.dart';

class ChatViewTest extends StatefulWidget {
  const ChatViewTest({super.key});

  @override
  State<ChatViewTest> createState() => _ChatViewTestState();
}

class _ChatViewTestState extends State<ChatViewTest> {
  late ChatController _chatController;

  @override
  void initState() {
    super.initState();
    _chatController = ChatController(
      initialMessageList: [
        Message(
          id: '1',
          message: 'Hello! This is a test message.',
          createdAt: DateTime.now(),
          sentBy: '2',
        ),
      ],
      scrollController: ScrollController(),
      currentUser: const ChatUser(
        id: '1',
        name: 'Test User',
      ),
      otherUsers: const [
        ChatUser(
          id: '2',
          name: 'Other User',
        ),
      ],
    );
  }

  @override
  void dispose() {
    _chatController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('ChatView Test')),
      body: ChatView(
        chatController: _chatController,
        chatViewState: ChatViewState.hasMessages,
        onSendTap: (message, replyMessage, messageType) {
          _chatController.addMessage(
            Message(
              id: DateTime.now().toString(),
              message: message,
              createdAt: DateTime.now(),
              sentBy: _chatController.currentUser.id,
              messageType: messageType,
            ),
          );
        },
      ),
    );
  }
}
