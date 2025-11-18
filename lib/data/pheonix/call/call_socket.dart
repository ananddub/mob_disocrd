import 'package:flutter/foundation.dart';
import 'package:mob_disocrd/data/pheonix/call/service/service.dart';
import 'package:mob_disocrd/data/pheonix/connection/channel.dart';
import 'package:mob_disocrd/data/pheonix/connection/conn.dart';

/// Production ready WebSocket manager for call functionality
class CallSocket {
  CallSocket._();

  static SocketChannel? channel;
  static CallService? service;
  static bool _isInitialized = false;

  static Future<void> init() async {
    if (_isInitialized && channel != null && service != null) {
      debugPrint('CallSocket already initialized');
      return;
    }
    
    try {
      debugPrint('Initializing CallSocket...');
      
      // Create channel
      channel = await SocketConnection.createChannel("call");
      if (channel == null) {
        throw Exception('Failed to create call channel');
      }
      
      // Initialize service
      service = CallService();
      await service!.init(channel!);
      
      _isInitialized = true;
      debugPrint('CallSocket initialized successfully');
    } catch (e) {
      debugPrint('Error initializing CallSocket: $e');
      _isInitialized = false;
      channel = null;
      service = null;
      rethrow;
    }
  }

  static void dispose() {
    try {
      debugPrint('Disposing CallSocket...');
      
      service?.dispose();
      channel = null;
      service = null;
      _isInitialized = false;
      
      debugPrint('CallSocket disposed successfully');
    } catch (e) {
      debugPrint('Error disposing CallSocket: $e');
    }
  }

  static bool get isInitialized => _isInitialized;
}
