import 'package:flutter/material.dart';
import 'message_list_item.dart';

class MessagesList extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: 20,
      itemBuilder: (context, index) => MessageListItem(index: index),
    );
  }
}
