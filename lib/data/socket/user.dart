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
    socket.on('status', (data) {
      print('get status status: $data');
      if (data == null ||
          !(data is Map) ||
          !data.containsKey('status') ||
          !data.containsKey('id'))
        return;

      Services.user.updateStatus(data['status'], data['id']);
    });
  }

  void lisetDb() {
    Services.user.getMainUser().watchSingleOrNull().listen((value) {
      // cuostomEmit('status', value);
    });
  }
}
