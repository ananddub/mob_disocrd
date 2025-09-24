import 'dart:developer';

import 'package:mob_disocrd/data/service/service.dart';
import 'package:mob_disocrd/data/socket/payload.dart';
import 'package:mob_disocrd/main.dart';

class UserSocket {
  void init() async {
    await Services.user.updateStatus("online", 1);
    lisetDb();
    listnerServer();
  }

  void listnerServer() {
    socket.on('update:profile', (data) {
      print('user update: $data');
      if (data == null ||
          !(data is Map) ||
          !data.containsKey('username') ||
          !data.containsKey('email') ||
          !data.containsKey('id'))
        return;
      Services.user.updateUser(
        data['username'],
        data['email'],
        data['fullName'],
        data['profilePic'],
        data['status'] ?? 'offline',
        data['bio'],
        data['colorCode'],
        data['backgroundColor'],
        data['backgroundPic'],
        data['id'],
      );
    });
  }

  void lisetDb() {
    Services.user.getMainUser().watchSingleOrNull().listen((value) {
      // cuostomEmit('status', value);
    });
  }
}
