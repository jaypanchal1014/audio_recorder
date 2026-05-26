// audio_recorder.dart

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_audio_recorder/flutter_audio_recorder.dart';

class AudioRecorder extends StatefulWidget {
  final bool showTimer;

  final bool showPauseButton;

  final bool showPathButton;

  const AudioRecorder({
    super.key,

    this.showTimer = true,

    this.showPauseButton = true,

    this.showPathButton = true,
  });

  @override
  State<AudioRecorder> createState() => _AudioRecorderState();
}

class _AudioRecorderState extends State<AudioRecorder> {
  final controller = RecorderController();

  Timer? timer;

  int seconds = 0;

  /// PATH CONTROLLER
  final pathController = TextEditingController();

  void startTimer() {
    timer = Timer.periodic(const Duration(seconds: 1), (_) {
      setState(() {
        seconds++;
      });
    });
  }

  void stopTimer() {
    timer?.cancel();

    setState(() {
      seconds = 0;
    });
  }

  String formatTime() {
    final minutes = seconds ~/ 60;

    final remainingSeconds = seconds % 60;

    return '$minutes:'
        '${remainingSeconds.toString().padLeft(2, '0')}';
  }

  /// PATH DIALOG
  void showPathDialog() {
    pathController.text = controller.savePath;

    showDialog(
      context: context,

      builder: (_) {
        return AlertDialog(
          title: const Text('Set Save Path'),

          content: TextField(
            controller: pathController,

            decoration: const InputDecoration(
              hintText: '/storage/emulated/0/Recordings',
            ),
          ),

          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },

              child: const Text('Cancel'),
            ),

            ElevatedButton(
              onPressed: () {
                controller.setPath(pathController.text);

                Navigator.pop(context);

                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Path Set:\n${controller.savePath}')),
                );
              },

              child: const Text('Save'),
            ),
          ],
        );
      },
    );
  }

  @override
  void dispose() {
    timer?.cancel();

    controller.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,

      children: [
        /// TIMER
        if (widget.showTimer)
          Text(
            formatTime(),

            style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
          ),

        const SizedBox(height: 20),

        /// PATH BUTTON
        if (widget.showPathButton)
          ElevatedButton.icon(
            onPressed: showPathDialog,

            icon: const Icon(Icons.folder),

            label: const Text('Set Save Path'),
          ),

        const SizedBox(height: 20),

        /// CONTROLS
        Row(
          mainAxisAlignment: MainAxisAlignment.center,

          children: [
            /// RECORD / STOP
            IconButton(
              onPressed: () async {
                if (controller.isRecording) {
                  await controller.stop();

                  stopTimer();
                } else {
                  await controller.start();

                  startTimer();
                }

                setState(() {});
              },

              icon: Icon(
                controller.isRecording ? Icons.stop_circle : Icons.mic,

                color: controller.isRecording ? Colors.red : Colors.blue,

                size: 50,
              ),
            ),

            /// PAUSE / RESUME
            if (widget.showPauseButton)
              IconButton(
                onPressed: () async {
                  if (controller.isPaused) {
                    await controller.resume();

                    startTimer();
                  } else {
                    await controller.pause();

                    timer?.cancel();
                  }

                  setState(() {});
                },

                icon: Icon(
                  controller.isPaused ? Icons.play_arrow : Icons.pause,

                  size: 40,
                ),
              ),
          ],
        ),

        const SizedBox(height: 20),

        /// FILE PATH
        if (controller.recordedFilePath != null)
          Padding(
            padding: const EdgeInsets.all(12),

            child: SelectableText(
              'Saved To:\n'
              '${controller.recordedFilePath}',

              textAlign: TextAlign.center,
            ),
          ),
      ],
    );
  }
}
