import 'package:flutter/material.dart';
import 'screen_share_example.dart';

void main() {
  runApp(TestMyApp());
}

class TestMyApp extends StatelessWidget {
  const TestMyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Screen Share Test',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: ScreenShareWidget(),
    );
  }
}
