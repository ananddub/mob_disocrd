import 'package:flutter_webrtc/flutter_webrtc.dart';
import 'package:flutter/services.dart';
import 'dart:io';

class ScreenShareService {
  MediaStream? _localStream;
  static const platform = MethodChannel('screen_capture');

  Future<MediaStream?> startScreenShare() async {
    try {
      // Start foreground service first
      if (Platform.isAndroid) {
        await platform.invokeMethod('startScreenCaptureService');
        await Future.delayed(Duration(milliseconds: 500)); // Wait for service
      }
      
      // Try actual screen capture
      _localStream = await navigator.mediaDevices.getDisplayMedia({
        'video': {
          'width': {'ideal': 1280},
          'height': {'ideal': 720},
          'frameRate': {'ideal': 30}
        },
        'audio': false,
      });
      
      print('Screen capture started successfully');
      return _localStream;
    } catch (e) {
      print('Screen capture failed: $e');
      
      // If screen capture fails, show error
      throw Exception('Screen capture not supported on this device. Error: $e');
    }
  }

  Future<void> stopScreenShare() async {
    if (_localStream != null) {
      _localStream!.getTracks().forEach((track) {
        track.stop();
      });
      await _localStream!.dispose();
      _localStream = null;
      
      // Stop foreground service
      if (Platform.isAndroid) {
        try {
          await platform.invokeMethod('stopScreenCaptureService');
        } catch (e) {
          print('Failed to stop service: $e');
        }
      }
      
      print('Screen share stopped');
    }
  }
}
