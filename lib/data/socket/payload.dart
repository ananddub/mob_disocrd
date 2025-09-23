import 'package:mob_disocrd/main.dart';

void cuostomEmit(String event, payload) {
  socket.emit('emit', {'event': event, 'payload': payload});
}
