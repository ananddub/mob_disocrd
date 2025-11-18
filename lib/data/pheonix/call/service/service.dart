import 'package:flutter_webrtc/flutter_webrtc.dart';
import 'package:mob_disocrd/data/pheonix/call/constant/call_socket_type.dart';
import 'package:mob_disocrd/data/pheonix/call/controllers/controller.dart';
import 'package:mob_disocrd/data/pheonix/call/event/event.dart';
import 'package:mob_disocrd/data/pheonix/call/models/call_models.dart';
import 'package:mob_disocrd/data/pheonix/connection/channel.dart';
import 'package:mob_disocrd/data/pheonix/connection/model/payload.dart';

class CallService {
  static SocketChannel? channel;
  CallController controller = CallController();
  CallEvent? callEvent;
  
  Future<void> init(SocketChannel socketChannel) async {
    if (CallService.channel != null) return;
    
    CallService.channel = socketChannel;
    registerEvents();
  }

  void registerEvents() {
    if (channel == null) return;
    
    callEvent = CallEvent(channel!, controller);
    callEvent!.init();
  }

  void dispose() {
    callEvent = null;
    channel = null;
  }

  // Call management methods
  Future<void> inviteToCall({
    required String targetUserId,
    required String callId,
    String callType = 'video',
  }) async {
    if (channel == null) return;
    
    try {
      final invite = CallInvite(
        user: UserData(id: targetUserId, username: 'User'),
        callId: callId,
        callType: callType,
      );
      
      channel!.push(
        CallSocketType.callInvite,
        SocketPayload(invite.toJson(), CallSocketType.callInvite, targetUserId),
      );
    } catch (e) {
      // Error handled silently
    }
  }

  Future<void> acceptCall({
    required String callId,
    required String userId,
  }) async {
    if (channel == null) return;
    
    try {
      final response = CallResponse(
        callId: callId,
        userId: userId,
        accepted: true,
      );
      
      channel!.push(
        CallSocketType.callAccept,
        SocketPayload(response.toJson(), CallSocketType.callAccept, userId),
      );
    } catch (e) {
      // Error handled silently
    }
  }

  Future<void> rejectCall({
    required String callId,
    required String userId,
  }) async {
    if (channel == null) return;
    
    try {
      final response = CallResponse(
        callId: callId,
        userId: userId,
        accepted: false,
      );
      
      channel!.push(
        CallSocketType.callReject,
        SocketPayload(response.toJson(), CallSocketType.callReject, userId),
      );
    } catch (e) {
      // Error handled silently
    }
  }

  Future<void> endCall({
    required String callId,
    required String userId,
  }) async {
    if (channel == null) return;
    
    try {
      final callEnd = CallEnd(callId: callId, userId: userId);
      
      channel!.push(
        CallSocketType.callLeave,
        SocketPayload(callEnd.toJson(), CallSocketType.callLeave, userId),
      );
    } catch (e) {
      // Error handled silently
    }
  }

  // WebRTC methods
  Future<void> sendOffer({
    required RTCSessionDescription offer,
    required String sender,
  }) async {
    if (channel == null) return;
    
    try {
      channel!.push(
        WebRtcEventType.offer,
        SocketPayload(offer.toMap(), WebRtcEventType.offer, sender),
      );
    } catch (e) {
      // Error handled silently
    }
  }

  Future<void> sendAnswer({
    required RTCSessionDescription answer,
    required String sender,
  }) async {
    if (channel == null) return;
    
    try {
      channel!.push(
        WebRtcEventType.answer,
        SocketPayload(answer.toMap(), WebRtcEventType.answer, sender),
      );
    } catch (e) {
      // Error handled silently
    }
  }

  Future<void> sendIceCandidate({
    required RTCIceCandidate candidate,
    required String sender,
  }) async {
    if (channel == null) return;
    
    try {
      channel!.push(
        WebRtcEventType.iceCandidate,
        SocketPayload(candidate.toMap(), WebRtcEventType.iceCandidate, sender),
      );
    } catch (e) {
      // Error handled silently
    }
  }
}
