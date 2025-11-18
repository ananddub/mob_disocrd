import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_webrtc/flutter_webrtc.dart';
import 'package:mob_disocrd/core/color_theme.dart';
import 'providers/call_provider.dart';

class CallScreen extends ConsumerStatefulWidget {
  @override
  ConsumerState<CallScreen> createState() => _CallScreenState();
}

class _CallScreenState extends ConsumerState<CallScreen> {
  final RTCVideoRenderer _localRenderer = RTCVideoRenderer();
  final RTCVideoRenderer _remoteRenderer = RTCVideoRenderer();

  @override
  void initState() {
    super.initState();
    _localRenderer.initialize();
    _remoteRenderer.initialize();
  }

  @override
  Widget build(BuildContext context) {
    final callData = ref.watch(callProvider);
    final callNotifier = ref.read(callProvider.notifier);

    // Update renderers when streams change
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_localRenderer.srcObject != callData.localStream) {
        _localRenderer.srcObject = callData.localStream;
      }
      if (_remoteRenderer.srcObject != callData.remoteStream) {
        _remoteRenderer.srcObject = callData.remoteStream;
      }
    });

    return Scaffold(
      appBar: AppBar(
        title: Text(''),

        centerTitle: true,
        backgroundColor: DiscordTheme.black,
        surfaceTintColor: DiscordTheme.black,
      ),
      backgroundColor: DiscordTheme.black,
      body: Stack(
        children: [
          // Video Views
          Column(
            children: [
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          children: [
                            Text(
                              'Local',
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            Expanded(child: RTCVideoView(_localRenderer)),
                          ],
                        ),
                      ),
                      Expanded(
                        child: Column(
                          children: [
                            Text(
                              'Remote',
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            Expanded(child: RTCVideoView(_remoteRenderer)),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Controls
              Container(
                padding: EdgeInsets.all(20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    if (callData.state == CallState.idle)
                      ElevatedButton.icon(
                        onPressed: () => callNotifier.makeCall("1"),
                        icon: Icon(Icons.call),
                        label: Text('Start Call'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green,
                        ),
                      ),

                    if (callData.state == CallState.connected ||
                        callData.state == CallState.calling)
                      ElevatedButton.icon(
                        onPressed: () => callNotifier.endCall(),
                        icon: Icon(Icons.call_end),
                        label: Text('End Call'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red,
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),

          // Incoming Call Dialog
          if (callData.state == CallState.incoming)
            IncomingCallDialog(
              onAccept: () => callNotifier.acceptCall(),
              onReject: () => callNotifier.rejectCall(),
            ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _localRenderer.dispose();
    _remoteRenderer.dispose();
    super.dispose();
  }
}

class IncomingCallDialog extends StatelessWidget {
  final VoidCallback onAccept;
  final VoidCallback onReject;

  const IncomingCallDialog({required this.onAccept, required this.onReject});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.black54,
      child: Center(
        child: Card(
          margin: EdgeInsets.all(20),
          child: Padding(
            padding: EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.call, size: 50, color: Colors.blue),
                SizedBox(height: 10),
                Text(
                  'Incoming Call',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    ElevatedButton.icon(
                      onPressed: onReject,
                      icon: Icon(Icons.call_end),
                      label: Text('Reject'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                      ),
                    ),
                    ElevatedButton.icon(
                      onPressed: onAccept,
                      icon: Icon(Icons.call),
                      label: Text('Accept'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
