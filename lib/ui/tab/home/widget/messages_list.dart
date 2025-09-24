import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mob_disocrd/data/database/database.dart';
import 'package:mob_disocrd/data/service/service.dart';
import 'package:mob_disocrd/ui/tab/home/provider/server.dart';
import 'message_list_item.dart';

class MessagesList extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return StreamBuilder<List<MessageData>>(
      stream: Services.message.getAllMessages().watch(),
      builder: (context, snapshot) {
        // print('data go ${snapshot.data}');
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Center(child: CircularProgressIndicator());
        } else if (snapshot.hasError) {
          return Center(child: Text('Error: ${snapshot.error}'));
        } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
          return Center(child: Text('No messages'));
        } else {
          final messages = snapshot.data!;
          return ListView.separated(
            itemCount: messages.length,
            separatorBuilder: (context, index) => SizedBox(height: 0),
            itemBuilder: (context, index) {
              final message = messages[index];
              return MessageListItem(message: message);
            },
          );
        }
      },
    );
  }
}
