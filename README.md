# Flutter Audio Recorder

A lightweight and reusable Flutter audio recorder package with recording controls, pause/resume support, timers, custom save paths, and local audio saving.

---

# ✨ Features

- 🎙 Audio Recording
- ⏸ Pause / Resume Recording
- ⏹ Stop Recording
- ⏱ Recording Timer
- 📁 Custom Save Path Support
- 💾 Local Audio Saving
- ⚡ Lightweight & Fast
- 📱 Responsive UI
- 🧠 Reusable Recorder Architecture
- 🔄 Real-time Timer Updates

---

### demo



https://github.com/user-attachments/assets/2bda2cfd-9e21-479e-b5dc-e46b18600b34


# 📦 Installation

Add dependency in your `pubspec.yaml`:

```yaml
dependencies:
  flutter_audio_recorder:
    path: ../

  record: ^5.1.2

  path_provider: ^2.1.3
```

Then run:

```bash
flutter pub get
```

OR terminal commands:

```bash
flutter pub add record path_provider
```

---

# 🚀 Import

```dart
import 'package:flutter_audio_recorder/flutter_audio_recorder.dart';
```

---

# 🛠 Basic Usage

```dart
const AudioRecorder()
```

---

# 📱 Full Example

```dart
import 'package:flutter/material.dart';

import 'package:flutter_audio_recorder/flutter_audio_recorder.dart';

void main() {
  runApp(const MyApp());
}

class MyApp
    extends StatelessWidget {

  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {

    return MaterialApp(
      debugShowCheckedModeBanner:
          false,

      home: const DemoPage(),
    );
  }
}

class DemoPage
    extends StatelessWidget {

  const DemoPage({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text(
          'Audio Recorder',
        ),
      ),

      body: const Center(

        child: AudioRecorder(

          showTimer: true,

          showPauseButton: true,

          showPathButton: true,
        ),
      ),
    );
  }
}
```

---

# ⚙️ Available Parameters

| Parameter | Type | Description |
|---|---|---|
| `showTimer` | `bool` | Show recording timer |
| `showPauseButton` | `bool` | Show pause/resume button |
| `showPathButton` | `bool` | Show custom save path button |

---

# 🎙 Recording Controls

| Feature | Supported |
|---|---|
| Start Recording | ✅ |
| Stop Recording | ✅ |
| Pause Recording | ✅ |
| Resume Recording | ✅ |
| Timer | ✅ |
| Custom Save Path | ✅ |

---

# 📁 Custom Save Path

Users can manually choose recording save location.

Example:

```text
/storage/emulated/0/Recordings
```

Audio files will automatically save inside the selected folder.

---

# 💾 Saved Audio Example

```text
/storage/emulated/0/Recordings/audio_1716737282.m4a
```

---

# ⏱ Timer Support

The package automatically tracks recording duration:

```text
0:15
1:42
5:09
```

Pause/resume also correctly pauses the timer.

---



# 📂 Package Structure

```text
lib/
 ├── flutter_audio_recorder.dart
 └── src/
      ├── audio_recorder.dart
      ├── controller.dart
      
      
```

---



# 📄 License

MIT License

Copyright (c) 2026 Excelsior Technoliges

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
