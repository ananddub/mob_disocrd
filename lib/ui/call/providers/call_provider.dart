import 'package:flutter_riverpod/legacy.dart';
import 'package:flutter_webrtc/flutter_webrtc.dart';
import 'package:mob_disocrd/data/pheonix/call/call_socket.dart';
import 'package:mob_disocrd/data/pheonix/call/models/call_models.dart';
import 'package:mob_disocrd/test/peer_connection_service.dart';
import 'package:mob_disocrd/test/webrtc_screen_share.dart';

enum CallState { idle, calling, incoming, connected, ended, error }

class CallData {
  final CallState state;
  final CallInvite? incomingCall;
  final MediaStream? localStream;
  final MediaStream? remoteStream;
  final String? error;

  CallData({
    required this.state,
    this.incomingCall,
    this.localStream,
    this.remoteStream,
    this.error,
  });

  CallData copyWith({
    CallState? callState,
    CallInvite? incomingCall,
    MediaStream? localStream,
    MediaStream? remoteStream,
    String? error,
  }) {
    return CallData(
      state: callState ?? state,
      incomingCall: incomingCall ?? this.incomingCall,
      localStream: localStream ?? this.localStream,
      remoteStream: remoteStream ?? this.remoteStream,
      error: error ?? this.error,
    );
  }
}

class CallNotifier extends StateNotifier<CallData> {
  final PeerConnectionService _peerService = PeerConnectionService();
  final ScreenShareService _screenShare = ScreenShareService();
  bool _isInitialized = false;

  CallNotifier() : super(CallData(state: CallState.idle)) {
    _init();
  }

  Future<void> _init() async {
    if (_isInitialized) return;

    try {
      await CallSocket.init();
      _setupCallController();
      _setupPeerConnection();
      _isInitialized = true;
      // print('CallNotifier initialized successfully');
    } catch (e) {
      // print('Error initializing CallNotifier: $e');
      state = state.copyWith(callState: CallState.error, error: e.toString());
    }
  }

  void _setupCallController() {
    final controller = CallSocket.service?.controller;
    if (controller == null) {
      // print('Warning: CallController not available');
      return;
    }

    controller.onIncomingCall = (callInvite) {
      // print('Incoming call from: ${callInvite.user.username}');
      state = state.copyWith(
        callState: CallState.incoming,
        incomingCall: callInvite,
      );
    };

    controller.onCallResponse = (response) {
      if (response.accepted) {
        // print('Call accepted by remote user');
        state = state.copyWith(callState: CallState.connected);
      } else {
        // print('Call rejected by remote user');
        state = CallData(state: CallState.ended);
      }
    };

    controller.onCallEnd = (callEnd) {
      // print('Call ended by remote user');
      endCall();
    };

    controller.onOffer = (offer) async {
      try {
        // print('Received WebRTC offer');
        if (_peerService.peerConnection == null) {
          await _peerService.initialize();
        }
        await _peerService.createAnswer(offer);
      } catch (e) {
        // print('Error handling offer: $e');
        state = state.copyWith(callState: CallState.error, error: e.toString());
      }
    };

    controller.onAnswer = (answer) async {
      try {
        // print('Received WebRTC answer');
        await _peerService.setAnswer(answer);
        state = state.copyWith(callState: CallState.connected);
      } catch (e) {
        // print('Error handling answer: $e');
        state = state.copyWith(callState: CallState.error, error: e.toString());
      }
    };

    controller.onIceCandidate = (candidate) {
      try {
        // print('Received ICE candidate');
        _peerService.addIceCandidate(candidate);
      } catch (e) {
        // print('Error handling ICE candidate: $e');
      }
    };
  }

  void _setupPeerConnection() {
    _peerService.onOffer = (offer) {
      CallSocket.service?.sendOffer(offer: offer, sender: "user");
    };

    _peerService.onAnswer = (answer) {
      CallSocket.service?.sendAnswer(answer: answer, sender: "user");
    };

    _peerService.onIceCandidate = (candidate) {
      CallSocket.service?.sendIceCandidate(
        candidate: candidate,
        sender: "user",
      );
    };

    _peerService.onRemoteStream = (stream) {
      state = state.copyWith(remoteStream: stream);
    };
  }

  Future<void> makeCall(String targetUserId) async {
    if (!_isInitialized) {
      await _init();
    }

    try {
      state = state.copyWith(callState: CallState.calling);

      final callId = DateTime.now().millisecondsSinceEpoch.toString();

      await CallSocket.service?.inviteToCall(
        targetUserId: targetUserId,
        callId: callId,
      );

      final localStream = await _screenShare.startScreenShare();
      state = state.copyWith(localStream: localStream);

      if (_peerService.peerConnection == null) {
        await _peerService.initialize();
      }

      if (localStream != null) {
        await _peerService.createOffer(localStream);
      }
    } catch (e) {
      state = state.copyWith(callState: CallState.error, error: e.toString());
    }
  }

  Future<void> acceptCall() async {
    final callInvite = state.incomingCall;
    if (callInvite == null) {
      print('Error: No incoming call to accept');
      return;
    }

    try {
      // print('Accepting call: ${callInvite.callId}');

      await CallSocket.service?.acceptCall(
        callId: callInvite.callId,
        userId: callInvite.user.id,
      );

      state = state.copyWith(callState: CallState.connected);
      // print('Call accepted successfully');
    } catch (e) {
      // print('Error accepting call: $e');
      state = state.copyWith(callState: CallState.error, error: e.toString());
    }
  }

  Future<void> rejectCall() async {
    final callInvite = state.incomingCall;
    if (callInvite == null) {
      // print('Error: No incoming call to reject');
      return;
    }

    try {
      // print('Rejecting call: ${callInvite.callId}');

      await CallSocket.service?.rejectCall(
        callId: callInvite.callId,
        userId: callInvite.user.id,
      );

      state = CallData(state: CallState.idle);
      // print('Call rejected successfully');
    } catch (e) {
      // print('Error rejecting call: $e');
      state = state.copyWith(callState: CallState.error, error: e.toString());
    }
  }

  Future<void> endCall() async {
    try {
      // print('Ending call');

      final callInvite = state.incomingCall;
      if (callInvite != null) {
        await CallSocket.service?.endCall(
          callId: callInvite.callId,
          userId: callInvite.user.id,
        );
      }

      // Stop media streams
      state.localStream?.getTracks().forEach((track) => track.stop());
      state.remoteStream?.getTracks().forEach((track) => track.stop());

      // Stop screen share
      await _screenShare.stopScreenShare();

      // Dispose peer connection
      _peerService.dispose();

      state = CallData(state: CallState.ended);
      // print('Call ended successfully');
    } catch (e) {
      // print('Error ending call: $e');
      state = state.copyWith(callState: CallState.error, error: e.toString());
    }
  }

  @override
  void dispose() {
    _peerService.dispose();
    _screenShare.stopScreenShare();
    super.dispose();
  }
}

final callProvider = StateNotifierProvider<CallNotifier, CallData>((ref) {
  return CallNotifier();
});
