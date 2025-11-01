import 'package:flutter/widgets.dart';
import 'package:mob_disocrd/data/database/database.dart';
import 'package:mob_disocrd/data/repo/tables.dart';
import 'package:mob_disocrd/data/socket/model/user.dart';
import 'package:mob_disocrd/data/socket/socket.dart';
import 'package:phoenix_wings/phoenix_wings.dart';

class UserEvent{
    static String online= "friend:online";
    static String offline= "friend:offline";
    static String update="friend:update";
    static String request= "friend:request";
    static String accept= "friend:accept";
    static String block= "friend:block";
    static String reject= "friend:reject";
    static String online_list= "friend:list:online";
}
class UserSocket {
  static  PhoenixChannel? channel;
  static final userService = Tables.user;
  static final friendService = Tables.friend;
  
  static bool _initialized = false;
  
  static Future<void> init() async {
    if (_initialized) return;
    if (channel != null) return;
    final channelName = 'user:${await userService.getMainUser().getSingle().then((value) => value!.id)}';
    debugPrint("connecting to channel $channelName");
    final userData = await getUserData();
    channel = Phoenix.createChannel(channelName, userData.toJson());
    channel!.join();
    debugPrint("socket connected to channel $channelName");
    socketlisten();
    listenDb();
    _initialized = true;
  }

  static void socketlisten() {
    on(UserEvent.online, online);
    on(UserEvent.offline, offline);
    on(UserEvent.request, request);
    on(UserEvent.accept, accept);
    on(UserEvent.block, block);
    on(UserEvent.reject, reject);
    on(UserEvent.update, update);
    on(UserEvent.online_list, online_list);
  }

  static void online(payload) {
    userService.updateStatus(payload['status'], payload['user_id']);
  }

  static void offline(payload) {
    userService.updateStatus('offline', payload['user_id']);
  }

  static Future<void> request(payload) async {
    debugPrint("freind request from ${payload}");
    final user = payload['user'];
    await userService.createUser(
      username: user['username'],
      email: user['email'],
      fullName: user['full_name'],
      profilePic: user['profile_pic'],
      isMain: false,
      status: user['status'],
      bio: user['bio'],
      colorCode: user['color_code'],
      backgroundColor: user['background_color'],
      backgroundPic: user['background_pic'],
      id: user['id'],
    );

    // await friendService.createFriend(
    //   user['user_id'],
    //   false,
    //   false,
    //   false,
    //   false,
    //   true,
    //   payload['status'],
    // );
  }

  static Future<void> accept(payload) async {
    final user = payload['user'];
    await userService.createUser(
      username: user['username'],
      email: user['email'],
      fullName: user['full_name'],
      profilePic: user['profile_pic'],
      isMain: false,
      status: user['status'],
      bio: user['bio'],
      colorCode: user['color_code'],
      backgroundColor: user['background_color'],
      backgroundPic: user['background_pic'],
      id: user['id'],
       
    );
    // await friendService.createFriend(
    //   user['id'],
    //   true,
    //   false,
    //   false,
    //   false,
    //   false,
    //   user['status'],
    // );
  }

  static sendFreindRequest(int friendId) {
    push(UserEvent.request, {
      'friend_id': friendId,
    });
  }

  static Future<void> block(payload) async {
    final user = payload['user'];
    await userService.createUser(
      username: user['username'],
      email: user['email'],
      fullName: user['full_name'],
      profilePic: user['profile_pic'],
      isMain: false,
      status: user['status'],
      bio: user['bio'],
      colorCode: user['color_code'],
      backgroundColor: user['background_color'],
      backgroundPic: user['background_pic'],
      id: user['id'],
       

    );
    // await friendService.createFriend(
    //   user['id'],
    //   false,
    //   true,
    //   false,
    //   false,
    //   false,
    //   user['status'],
    // );
  }

  static Future<void> reject(payload) async {
    await friendService.deleteFriend(payload['friend_id']);
  }

  static Future<void> update(payload) async {
    final user = payload['user'];
    await userService.createUser(
      username: user['username'],
      email: user['email'],
      fullName: user['full_name'],
      profilePic: user['profile_pic'],
      isMain: false,
      status: user['status'],
      bio: user['bio'],
      colorCode: user['color_code'],
      backgroundColor: user['background_color'],
      backgroundPic: user['background_pic'],
      id: user['id'],
       


    );
  }

  static void online_list(payload) {
    // final onlineFriends = payload['online_friends'] as List<dynamic>;
    // for (var friend in onlineFriends) {
    //   userService.updateStatus(friend['status'], friend['id']);
    // }
  }

  static void listenDb() {
    userService.getMainUser().watchSingleOrNull().listen((value) {
      if (value != null) {
        push(UserEvent.update, value.toJson());
      }
    });
  }

  static Future<UserDataSocket> getUserData() async {
    final user = await userService.getMainUser().getSingle();
    final friends = await friendService.getFreindsOnly().get();
    final nonNullableFriends = friends
        .where((friend) => friend != null)
        .cast<FreindData>()
        .toList();
    return UserDataSocket(user: user!, friends: nonNullableFriends);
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
