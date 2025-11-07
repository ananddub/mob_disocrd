import 'package:flutter_webrtc/flutter_webrtc.dart';

class PeerConnectionService {
  RTCPeerConnection? peerConnection;
  Function(RTCSessionDescription)? onOffer;
  Function(RTCSessionDescription)? onAnswer;
  Function(RTCIceCandidate)? onIceCandidate;
  Function(MediaStream)? onRemoteStream;

  Future<void> initialize() async {
    print('Initializing peer connection...');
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
    print('Peer connection created: ${peerConnection != null}');

    peerConnection!.onIceCandidate = (candidate) {
      onIceCandidate?.call(candidate);
    };

    peerConnection!.onTrack = (event) {
      print('Received remote track: ${event.track.kind}');
      if (event.streams.isNotEmpty) {
        print('Setting remote stream');
        onRemoteStream?.call(event.streams[0]);
      }
    };

    peerConnection!.onConnectionState = (state) {
      print('Connection state: $state');
      if (state == RTCPeerConnectionState.RTCPeerConnectionStateFailed) {
        print('Connection failed, attempting restart...');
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
      print('Already have local offer, ignoring remote offer');
      return;
    }
    
    try {
      print('Offer SDP length: ${offer.sdp?.length}');
      print('Signaling state: ${peerConnection!.signalingState}');
      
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
      print('Error in createAnswer: $e');
      throw e;
    }
  }

  Future<void> setAnswer(RTCSessionDescription answer) async {
    if (peerConnection!.signalingState == RTCSignalingState.RTCSignalingStateHaveLocalOffer) {
      await peerConnection!.setRemoteDescription(answer);
    } else {
      print('Ignoring answer - wrong state: ${peerConnection!.signalingState}');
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
