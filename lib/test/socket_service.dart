import 'package:socket_io_client/socket_io_client.dart' as IO;
import 'package:flutter_webrtc/flutter_webrtc.dart';

class SocketService {
  IO.Socket? socket;
  Function(RTCSessionDescription)? onOffer;
  Function(RTCSessionDescription)? onAnswer;
  Function(RTCIceCandidate)? onIceCandidate;
  String? myId;

  void connect() {
    socket = IO.io('http://192.168.1.7:3000', <String, dynamic>{
      'transports': ['websocket'],
    });

    socket!.on('connect', (_) {
      myId = socket!.id;
      print('Connected to server with ID: $myId');
    });
    
    socket!.on('offer', (data) {
      print('Received offer');
      onOffer?.call(RTCSessionDescription(data['sdp'], 'offer'));
    });
    
    socket!.on('answer', (data) {
      print('Received answer');
      onAnswer?.call(RTCSessionDescription(data['sdp'], 'answer'));
    });
    
    socket!.on('ice-candidate', (data) {
      print('Received ICE candidate');
      onIceCandidate?.call(RTCIceCandidate(data['candidate'], data['sdpMid'], data['sdpMLineIndex']));
    });
  }

  void sendOffer(RTCSessionDescription offer) {
    print('Sending offer');
    socket!.emit('msg', {
      'event': 'offer',
      'data': {'sdp': offer.sdp},
    });
  }

  void sendAnswer(RTCSessionDescription answer) {
    print('Sending answer');
    socket!.emit('msg', {
      'event': 'answer',
      'data': {'sdp': answer.sdp},
    });
  }

  void sendIceCandidate(RTCIceCandidate candidate) {
    socket!.emit('msg', {
      'event': 'ice-candidate',
      'data': {
        'candidate': candidate.candidate,
        'sdpMid': candidate.sdpMid,
        'sdpMLineIndex': candidate.sdpMLineIndex,
      },
    });
  }

  void disconnect() {
    socket?.disconnect();
  }
}
