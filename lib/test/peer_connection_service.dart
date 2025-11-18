import 'package:flutter_webrtc/flutter_webrtc.dart';

class PeerConnectionService {
  RTCPeerConnection? peerConnection;
  Function(RTCSessionDescription)? onOffer;
  Function(RTCSessionDescription)? onAnswer;
  Function(RTCIceCandidate)? onIceCandidate;
  Function(MediaStream)? onRemoteStream;

  Future<void> initialize() async {
    peerConnection = await createPeerConnection({
      'iceServers': [
        {'urls': 'stun:stun.l.google.com:19302'},
        {'urls': 'stun:stun.l.google.com:5349'},
        {'urls': 'stun:stun1.l.google.com:3478'},
        {'urls': 'stun:stun1.l.google.com:5349'},
        {'urls': 'stun:stun2.l.google.com:19302'},
        {'urls': 'stun:stun2.l.google.com:5349'},
        {'urls': 'stun:stun3.l.google.com:3478'},
        {'urls': 'stun:stun3.l.google.com:5349'},
        {'urls': 'stun:stun4.l.google.com:19302'},
        {'urls': 'stun:stun4.l.google.com:5349'},
      ],
      'sdpSemantics': 'unified-plan'
    });

    peerConnection!.onIceCandidate = (candidate) {
      onIceCandidate?.call(candidate);
    };

    peerConnection!.onTrack = (event) {
      if (event.streams.isNotEmpty) {
        onRemoteStream?.call(event.streams[0]);
      }
    };

    peerConnection!.onConnectionState = (state) {
      if (state == RTCPeerConnectionState.RTCPeerConnectionStateFailed) {
        restartIce();
      }
    };
  }

  void restartIce() {
    peerConnection?.restartIce();
  }

  Future<void> createOffer(MediaStream stream) async {
    stream.getTracks().forEach((track) {
      peerConnection!.addTrack(track, stream);
    });
    
    final offer = await peerConnection!.createOffer({
      'offerToReceiveAudio': true,
      'offerToReceiveVideo': true,
    });
    await peerConnection!.setLocalDescription(offer);
    onOffer?.call(offer);
  }

  Future<void> createAnswer(RTCSessionDescription offer) async {
    if (peerConnection == null) {
      await initialize();
    }
    
    // Check if we're in the right state to receive an offer
    if (peerConnection!.signalingState == RTCSignalingState.RTCSignalingStateHaveLocalOffer) {
      return;
    }
    
    try {
      if (offer.sdp == null || offer.sdp!.length < 100) {
        throw Exception('SDP is too short or null');
      }
      
      await peerConnection!.setRemoteDescription(offer);
      final answer = await peerConnection!.createAnswer({
        'offerToReceiveAudio': true,
        'offerToReceiveVideo': true,
      });
      await peerConnection!.setLocalDescription(answer);
      onAnswer?.call(answer);
    } catch (e) {
      throw e;
    }
  }

  Future<void> setAnswer(RTCSessionDescription answer) async {
    if (peerConnection!.signalingState == RTCSignalingState.RTCSignalingStateHaveLocalOffer) {
      await peerConnection!.setRemoteDescription(answer);
    }
  }

  Future<void> addIceCandidate(RTCIceCandidate candidate) async {
    if (peerConnection != null) {
      await peerConnection!.addCandidate(candidate);
    }
  }

  void dispose() {
    peerConnection?.close();
  }
}
