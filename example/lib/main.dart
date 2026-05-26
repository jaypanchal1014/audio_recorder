import 'package:flutter/material.dart';

import 'package:flutter_audio_recorder/flutter_audio_recorder.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      home: const DemoPage(),
    );
  }
}

class DemoPage extends StatelessWidget {
  const DemoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Audio Recorder')),

      body: const Center(
        child: AudioRecorder(
          showTimer: true,
          showPathButton: true,
          showPauseButton: true,
        ),
      ),
    );
  }
}
