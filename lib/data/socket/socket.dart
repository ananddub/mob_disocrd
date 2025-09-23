import 'package:mob_disocrd/data/socket/user.dart';

class SocketService {
  static UserSocket userSocket = UserSocket();

  void init() {
    userSocket.init();
  }
}
