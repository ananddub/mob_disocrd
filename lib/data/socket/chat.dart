import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/widgets.dart';
import 'package:mob_disocrd/data/database/database.dart';
import 'package:mob_disocrd/data/repo/tables.dart';
import 'package:mob_disocrd/data/socket/model/user.dart';
import 'package:mob_disocrd/data/socket/socket.dart';
import 'package:phoenix_wings/phoenix_wings.dart';
import 'package:rxdart/rxdart.dart';
import 'package:uuid/uuid.dart';


class MsgEvent {
   static const String newMessage = "new:msg";
   static const String sendMessage = "send:msg";
   static const String deleteMessage = "delete:msg";
   static const String editMessage = "edit:msg";
   static const String addReaction = "add:reaction";
   static const String removeReaction = "remove:reaction";
   static const String typing = "start:typing";
   static const String stopTyping = "stop:typing";
   static const String addAttachment = "add:attachment";
   static const String removeAttachment = "remove:attachment";
}

class MsgSocket {
  static  PhoenixChannel? channel;
  static final userService = Tables.user;
  static final friendService = Tables.friend;
  static final messageService = Tables.message;
  
  static bool _initialized = false;
  
  static Future<void> init() async {
    if (_initialized) return;
    if (channel != null) return;

    // Use getSingleOrNull to avoid throwing when no main user exists yet
    final mainUser = await userService.getMainUser().getSingleOrNull();
    if (mainUser == null) {
      debugPrint('MsgSocket.init: no main user found; aborting socket init');
      return;
    }

    final channelName = 'chat:${mainUser.id}';
    channel = Phoenix.createChannel(channelName, {});
    channel!.join();
    socketlisten();
    listenDb();
    _initialized = true;
  }

  static void socketlisten() {
    on(MsgEvent.newMessage, newMessage);
    on(MsgEvent.deleteMessage, deleteMessage);
    on(MsgEvent.editMessage, editMessage);
    on(MsgEvent.addReaction, addReaction);
    on(MsgEvent.removeReaction, removeReaction);
    on(MsgEvent.typing, typing);
    on(MsgEvent.stopTyping, stopTyping);
    on(MsgEvent.addAttachment, addAttachment);
    on(MsgEvent.removeAttachment, removeAttachment);
  }

  static void newMessage(payload) async {
    final data = Map<String, dynamic>.from(payload ?? {});
    final user = Map<String, dynamic>.from(data['user'] ?? {});
    final message = Map<String, dynamic>.from(data['message'] ?? {});

    try {
      int parseInt(dynamic v) => v is int ? v : int.tryParse(v?.toString() ?? '') ?? 0;

      final parsedUserId = parseInt(message['sender_id']);
      final receiverId = parseInt(message['receiver_id']);

      final mainUser = await userService.getMainUser().getSingleOrNull();
      final userId = mainUser?.id ?? parsedUserId;

      await userService.createUser(
        username: user['username']?.toString() ?? '',
        email: user['email']?.toString() ?? '',
        fullName: user['full_name']?.toString() ?? '',
        profilePic: user['profile_pic']?.toString(),
        isMain: false,
        status: user['status']?.toString() ?? '',
        bio: user['bio']?.toString() ?? '',
        colorCode: user['color_code']?.toString() ?? '',
        backgroundColor: user['background_color']?.toString() ?? '',
        backgroundPic: null,
        id: parsedUserId,
      );

      // await friendService.createFriend(
      //   userId,
      //   false,
      //   false,
      //   false,
      //   false,
      //   false,
      //   user['status']?.toString() ?? '',
      // );

      // await messageService.createMessage(
      //   message['id']?.toString() ?? Uuid().v4(),
      //   receiverId,
      //   parsedUserId,
      //   message['reply_to_message_id'],
      //   message['content']?.toString() ?? '',
      //   false,
      //   true,
      // );

      debugPrint('New message processed: user=$parsedUserId receiver=$receiverId');
    } catch (e, st) {
      debugPrint('newMessage error: $e\n$st');
    }
  }

  static void deleteMessage(payload) {
    debugPrint("Message deleted: ${payload}");
    // Handle message deletion
  }

  static void editMessage(payload) {
    debugPrint("Message edited: ${payload}");
    // Handle message edit
  }

  static void addReaction(payload) {
    debugPrint("Reaction added: ${payload}");
    // Handle adding reaction
  }

  static void removeReaction(payload) {
    debugPrint("Reaction removed: ${payload}");
    // Handle removing reaction
  }

  static void typing(payload) {
    debugPrint("User typing: ${payload}");
    // Handle typing indicator
  }

  static void stopTyping(payload) {
    debugPrint("User stopped typing: ${payload}");
    // Handle stop typing indicator
  }

  static void addAttachment(payload) {
    debugPrint("Attachment added: ${payload}");
    // Handle adding attachment
  }

  static void removeAttachment(payload) {
    debugPrint("Attachment removed: ${payload}");
    // Handle removing attachment
  }

  static void listenDb() {

    userService.getMainUser().watchSingleOrNull().distinctUnique().listen((value) {
      if (value != null) {
        messageService.getMainUserMessagesUndelivered().watch().distinctUnique().listen((array) {
          for (final value in array) {
              push(MsgEvent.sendMessage, {
                'id': value.id,
                'receiver_id': value.reciverId,
                'sender_id': value.senderId,
                'is_edited': 0,
                'is_deleted': 0,
                'is_system': 0,
                'reply_to_message_id': value.replyToMessageId,
                'content': value.content,
                'isRead': value.isRead ? 1 : 0,
              });
              messageService.updateMessageDeliveryStatus('${value.id}', true);
          }
        });
      }
    });
  }

  static Future<void> sendMessage(
    String content,
    int friendId, {
    int? replyToMessageId,
  }) async {
    final mainUser = await userService.getMainUser().getSingleOrNull();
    if (mainUser == null) {
      debugPrint('sendMessage: no main user found; aborting send');
      return;
    }
    final userId = mainUser.id;
    final messageId = Uuid().v4();

    final a = 4;
    final b = 3;
    final friendId = userId == a ? b : a;
    final deviceInfo = DeviceInfoPlugin();
    final androidInfo = await deviceInfo.androidInfo;
    debugPrint(
      "Sending message to friend $friendId ${androidInfo.manufacturer.length} from user $userId: $content",
    );
    push(MsgEvent.sendMessage, {
      'id': messageId,
      'receiver_id': userId == 7 ? 4 : 7,
      'sender_id': userId,
      'is_edited': 0,
      'is_deleted': 0,
      'is_system': 0,
      'reply_to_message_id': replyToMessageId,
      'content': content,
      'isRead': 0,
    });
  }

  static Future<UserDataSocket> getUserData() async {
    final user = await userService.getMainUser().getSingleOrNull();
    if (user == null) {
      throw Exception('No main user found in local DB');
    }
    final friends = await friendService.getFreindsOnly().get();
    final nonNullableFriends = friends
        .where((friend) => friend != null)
        .cast<FreindData>()
        .toList();
    return UserDataSocket(user: user, friends: nonNullableFriends);
  }

  static void on(String topic, Function(dynamic) callback) {
    channel!.on(topic, (
      Map<dynamic, dynamic>? data,
      String? event,
      String? ref,
    ) {
      if (data != null) {
        callback(data);
      }
    });
  }

  static void push(String topic, Map<String, dynamic> payload) {
    channel!.push(event: topic, payload: payload);
  }
}
