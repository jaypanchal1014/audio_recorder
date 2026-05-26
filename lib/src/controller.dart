import 'dart:io';

import 'package:record/record.dart';

class RecorderController {
  final AudioRecorder recorder = AudioRecorder();

  bool isRecording = false;

  bool isPaused = false;

  String? recordedFilePath;

  String savePath = '/storage/emulated/0/Recordings';

  void setPath(String path) {
    savePath = path;
  }

  /// START
  Future<void> start() async {
    if (await recorder.hasPermission()) {
      final folder = Directory(savePath);

      if (!await folder.exists()) {
        await folder.create(recursive: true);
      }

      final path =
          '$savePath/audio_${DateTime.now().millisecondsSinceEpoch}.m4a';

      recordedFilePath = path;

      await recorder.start(
        const RecordConfig(
          encoder: AudioEncoder.aacLc,

          bitRate: 128000,

          sampleRate: 44100,
        ),

        path: path,
      );

      isRecording = true;

      isPaused = false;
    }
  }

  /// STOP
  Future<void> stop() async {
    await recorder.stop();

    isRecording = false;

    isPaused = false;
  }

  /// PAUSE
  Future<void> pause() async {
    try {
      await recorder.pause();

      isPaused = true;
    } catch (_) {
      /// FALLBACK
      await stop();
    }
  }

  /// RESUME
  Future<void> resume() async {
    try {
      await recorder.resume();

      isPaused = false;
    } catch (_) {
      /// DEVICE NOT SUPPORTED
    }
  }

  /// DISPOSE
  void dispose() {
    recorder.dispose();
  }
}
