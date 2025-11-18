import 'package:mob_disocrd/data/pheonix/call/constant/call_socket_type.dart';
import 'package:mob_disocrd/data/pheonix/call/controllers/controller.dart';
import 'package:mob_disocrd/data/pheonix/connection/channel.dart';

class CallEvent {
  SocketChannel channel;
  CallController _controller;
  CallEvent(this.channel, this._controller);
  
  void init() {
    // Call events
    channel.on(CallSocketType.callJoin, _controller.handleCallJoin);
    channel.on(CallSocketType.callInvite, _controller.handleCallInvite);
    channel.on(CallSocketType.callLeave, _controller.handleCallLeave);
    channel.on(CallSocketType.callAccept, _controller.handleCallAccept);
    channel.on(CallSocketType.callReject, _controller.handleCallReject);

    // WebRTC events
    channel.on(WebRtcEventType.answer, _controller.handleWebRtcAnswer);
    channel.on(WebRtcEventType.offer, _controller.handleWebRtcOffer);
    channel.on(WebRtcEventType.iceCandidate, _controller.handleWebRtcIceCandidate);
  }
}
