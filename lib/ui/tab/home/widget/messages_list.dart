import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mob_disocrd/data/database/database.dart';
import 'package:mob_disocrd/data/repo/service.dart';
import 'package:rxdart/subjects.dart';
import 'message_list_item.dart';

class MessagesList extends ConsumerWidget {
  final chat = BehaviorSubject<List<MessageData>>.seeded([]);

  MessagesList({super.key});
  void listner() {
    Services.message.getAllMessages().watch().listen((event) {
      chat.add(event);
    });
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    listner();
    return StreamBuilder<List<MessageData>>(
      stream: chat.stream,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Text('Message list error Error: ${snapshot.error}');
        }
        if (snapshot.data == null) {
          return SizedBox.shrink();
        }

        final messages = snapshot.data!;
        return ListView.separated(
          itemCount: messages.length,
          separatorBuilder: (context, index) => SizedBox(height: 0),
          itemBuilder: (context, index) {
            final message = messages[index];
            return MessageListItem(message: message);
          },
        );
      },
    );
  }
}
