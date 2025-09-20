import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mob_disocrd/ui/tab/home/provider/server.dart';
import 'message_list_item.dart';

class MessagesList extends ConsumerStatefulWidget {
  const MessagesList({Key? key}) : super(key: key);

  @override
  ConsumerState<MessagesList> createState() => _MessagesListState();
}

class _MessagesListState extends ConsumerState<MessagesList> {
  @override
  Widget build(BuildContext context) {
    return ref
        .watch(messageProvider)
        .when(
          data: (messages) {
            print(messages.length);
            return ListView.separated(
              itemCount: messages.length,
              separatorBuilder: (context, index) => SizedBox(height: 0),
              itemBuilder: (context, index) {
                final message = messages[index];
                return MessageListItem(message: message);
              },
            );
          },
          loading: () => Center(child: CircularProgressIndicator()),
          error: (error, stack) => Center(child: Text('Error: $error')),
        );
  }
}
