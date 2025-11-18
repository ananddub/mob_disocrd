class CallSocketType {
  CallSocketType._();
  static const String callInvite = "call:invite";
  static const String callJoin = "call:join";
  static const String callLeave = "call:leave";
  static const String callAccept = "call:accept";
  static const String callReject = "call:reject";
  static const String callEnd = "call:end";
  static const String incomingCall = "incoming_call";
  static const String callConnected = "call_connected";
}

class WebRtcEventType {
  static const String offer = "webrtc:offer";
  static const String answer = "webrtc:answer";
  static const String iceCandidate = "webrtc:ice-candidate";
}
