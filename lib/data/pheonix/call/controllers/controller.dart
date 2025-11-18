import 'package:flutter/foundation.dart';
import 'package:flutter_webrtc/flutter_webrtc.dart';
import 'package:mob_disocrd/data/pheonix/call/models/webrtc.dart';
import 'package:mob_disocrd/data/pheonix/call/models/call_models.dart';

class CallController {
  CallController();

  // WebRTC callbacks
  Function(RTCSessionDescription)? onOffer;
  Function(RTCSessionDescription)? onAnswer;
  Function(RTCIceCandidate)? onIceCandidate;

  // Call event callbacks
  Function(CallInvite)? onIncomingCall;
  Function(CallResponse)? onCallResponse;
  Function(CallEnd)? onCallEnd;
  Function(CallJoin)? onCallJoin;

  Future<void> handleCallJoin(dynamic payload) async {
    try {
      final callJoin = CallJoin.fromJson(payload);
      onCallJoin?.call(callJoin);
    } catch (e) {
      debugPrint('Error handling call join: $e');
    }
  }

  Future<void> handleCallInvite(dynamic payload) async {
    try {
      final callInvite = CallInvite.fromJson(payload);
      onIncomingCall?.call(callInvite);
    } catch (e) {
      debugPrint('Error handling call invite: $e');
    }
  }

  Future<void> handleCallLeave(dynamic payload) async {
    try {
      final callEnd = CallEnd.fromJson(payload);
      onCallEnd?.call(callEnd);
    } catch (e) {
      debugPrint('Error handling call leave: $e');
    }
  }

  Future<void> handleCallAccept(dynamic payload) async {
    try {
      final response = CallResponse.fromJson(payload);
      onCallResponse?.call(response);
    } catch (e) {
      debugPrint('Error handling call accept: $e');
    }
  }

  Future<void> handleCallReject(dynamic payload) async {
    try {
      final response = CallResponse.fromJson(payload);
      onCallResponse?.call(response);
    } catch (e) {
      debugPrint('Error handling call reject: $e');
    }
  }

  Future<void> handleWebRtcAnswer(dynamic payload) async {
    try {
      final data = Answer.fromJson(payload);
      if (onAnswer != null) {
        final answer = RTCSessionDescription(data.sdp, 'answer');
        onAnswer!(answer);
      }
    } catch (e) {
      debugPrint('Error handling WebRTC answer: $e');
    }
  }

  Future<void> handleWebRtcOffer(dynamic payload) async {
    try {
      final data = Offer.fromJson(payload);
      if (onOffer != null) {
        final offer = RTCSessionDescription(data.sdp, 'offer');
        onOffer!(offer);
      }
    } catch (e) {
      debugPrint('Error handling WebRTC offer: $e');
    }
  }

  Future<void> handleWebRtcIceCandidate(dynamic payload) async {
    try {
      final data = IceCandidate.fromJson(payload);
      if (onIceCandidate != null && data.candidate != null) {
        final candidate = RTCIceCandidate(
          data.candidate!,
          data.sdpMid,
          data.sdpMLineIndex,
        );
        onIceCandidate!(candidate);
      }
    } catch (e) {
      debugPrint('Error handling ICE candidate: $e');
    }
  }
}
