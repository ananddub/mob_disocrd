import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_webrtc/flutter_webrtc.dart';
import 'dart:convert';
import 'webrtc_screen_share.dart';
import 'peer_connection_service.dart';
import 'socket_service.dart';

class ScreenShareWidget extends StatefulWidget {
  const ScreenShareWidget({super.key});

  @override
  _ScreenShareWidgetState createState() => _ScreenShareWidgetState();
}

class _ScreenShareWidgetState extends State<ScreenShareWidget> {
  final ScreenShareService _screenShare = ScreenShareService();
  final PeerConnectionService _peerService = PeerConnectionService();
  final SocketService _socketService = SocketService();
  final RTCVideoRenderer _localRenderer = RTCVideoRenderer();
  final RTCVideoRenderer _remoteRenderer = RTCVideoRenderer();
  bool _isSharing = false;

  @override
  void initState() {
    super.initState();
    _localRenderer.initialize();
    _remoteRenderer.initialize();
    _setupPeerConnection();
    _setupSocket();
  }

  void _setupSocket() {
    _socketService.connect();
    
    _socketService.onOffer = (offer) async {
      if (_peerService.peerConnection == null) {
        await _peerService.initialize();
      }
      await _peerService.createAnswer(offer);
    };

    _socketService.onAnswer = (answer) async {
      await _peerService.setAnswer(answer);
    };

    _socketService.onIceCandidate = (candidate) {
      if (_peerService.peerConnection != null) {
        _peerService.addIceCandidate(candidate);
      }
    };
  }

  void _setupPeerConnection() async {
    _peerService.onOffer = (offer) {
      _socketService.sendOffer(offer);
    };

    _peerService.onAnswer = (answer) {
      _socketService.sendAnswer(answer);
    };

    _peerService.onRemoteStream = (stream) {
      print('Setting remote stream to renderer');
      setState(() {
        _remoteRenderer.srcObject = stream;
      });
    };

    _peerService.onIceCandidate = (candidate) {
      _socketService.sendIceCandidate(candidate);
    };
  }

  Future<void> _startShare() async {
    try {
      if (_isSharing) {
        // Stop sharing
        await _screenShare.stopScreenShare();
        _localRenderer.srcObject = null;
        _peerService.dispose();
        setState(() => _isSharing = false);
        return;
      }

      // Initialize peer connection for sender
      if (_peerService.peerConnection == null) {
        await _peerService.initialize();
      }

      final stream = await _screenShare.startScreenShare();
      if (stream != null) {
        _localRenderer.srcObject = stream;
        await _peerService.createOffer(stream);
        setState(() => _isSharing = true);
      }
    } catch (e) {
      print('Error in start share: $e');
      setState(() => _isSharing = false);
      
      // Show error to user
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Screen capture failed: ${e.toString()}'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Screen Share'),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            // Video Views
            Container(
              height: 300,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      margin: EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: Colors.black12,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Column(
                        children: [
                          Text('Local', style: TextStyle(fontWeight: FontWeight.bold)),
                          Expanded(child: RTCVideoView(_localRenderer, mirror: false)),
                        ],
                      ),
                    ),
                  ),
                  Expanded(
                    child: Container(
                      margin: EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: Colors.black12,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Column(
                        children: [
                          Text('Remote', style: TextStyle(fontWeight: FontWeight.bold)),
                          Expanded(child: RTCVideoView(_remoteRenderer, mirror: false)),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),
            
            // Control Button
            ElevatedButton.icon(
              onPressed: _startShare,
              icon: Icon(_isSharing ? Icons.stop : Icons.screen_share),
              label: Text(_isSharing ? 'Stop Share' : 'Start Share'),
              style: ElevatedButton.styleFrom(
                backgroundColor: _isSharing ? Colors.red : Colors.green,
                padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
              ),
            ),
            SizedBox(height: 20),
            
            // Status
            Container(
              padding: EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.info, color: Colors.blue),
                  SizedBox(width: 8),
                  Text('Status: ${_isSharing ? "Sharing Screen" : "Ready to Share"}'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _localRenderer.dispose();
    _remoteRenderer.dispose();
    _screenShare.stopScreenShare();
    _peerService.dispose();
    _socketService.disconnect();
    super.dispose();
  }
}
