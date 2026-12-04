# 1. Introduction to Multimedia

### History and Evolution of Multimedia

When we talk about multimedia, we refer to systems that use different physical or digital media to present or communicate information (*multiple media*). These media can include images, animations, sounds, and videos, with the possibility of user interaction.

**References**

- Multimedia on Wikipedia: [https://es.wikipedia.org/wiki/Multimedia](https://es.wikipedia.org/wiki/Multimedia)

Let's take a look at how multimedia has evolved over the last few decades:

- **1970s–1980s**: Experimentation with digital multimedia technologies begins in research and development, particularly in digital audio systems, such as audio digitization in laboratories.
- **1990s**: The first digital formats appear, making multimedia accessible on personal computers and consumer devices:
  - ***Audio***: Formats such as WAV (1991), which provides high-quality uncompressed audio, and MP3 (1995), which reduces file size through lossy compression.
  - ***Images***: Formats such as JPEG (1992), a lossy compression format, and PNG (1996), which supports lossless compression and transparency.
  - ***Video***: The first versions of MPEG (Moving Picture Experts Group) appear, establishing standards for digital video compression.
- **2000s**: Multimedia streaming over the Internet becomes increasingly popular, marking the beginning of online video.
  - **Video**: Formats such as MP4 (standardized in 2001), DivX (2000), and MKV (2002) emerge, offering high quality with efficient compression. MKV stands out as a flexible container supporting multiple content tracks, making it ideal for storing and distributing videos with subtitles and audio in different languages.
  - **Content Platforms**: YouTube launches in 2005, driving the widespread consumption of online video.
  - **Images and Graphics**: PNG becomes increasingly popular in web applications due to its support for transparency.
- **Today**: Interactive and immersive multimedia becomes increasingly important, with formats and technologies designed for real-time streaming, virtual reality, and augmented reality:
  - ***Next-Generation Video and Audio***: Support for H.265 (HEVC) and Opus is introduced, enabling high-quality streaming with lower bandwidth requirements.
  - ***Virtual and Augmented Reality***: New 3D formats and technologies for interactive and immersive graphics emerge.
  - ***Cloud Streaming and Storage***: Tools such as HTTP Live Streaming (HLS) are used to stream content in real time.

**Types of Multimedia**

Depending on user interaction, multimedia can be classified into:

- **Linear Multimedia**: Users have no control over the media elements of a multimedia product. Content is presented sequentially, as in continuously playing video or audio.
- **Non-Linear Multimedia**: Content is presented interactively, such as in an image gallery or an application where users can control the flow of content.

### Flutter as a Multimedia Development Environment

As we know, Flutter offers high performance thanks to its rendering engine, which enables fast rendering of graphics and animations.

**Rendering Engines: Impeller vs. Skia**

[Impeller](https://docs.flutter.dev/perf/impeller) was introduced as Flutter's default rendering engine in version 3.27 (December 2024), replacing the traditionally used Skia engine.

- On iOS, Impeller has been used since version 3.29, and Skia is no longer supported.
- On Android, devices running API 29 or later with Vulkan support use Impeller. Devices that do not meet these requirements fall back to the previous rendering engine.

Flutter also supports multimedia playback through extensions such as *audioplayers* and *video_player*, which simplify multimedia playback.

As a disadvantage, Flutter is less suitable for intensive real-time multimedia processing, such as advanced audio and video manipulation.

Regarding format compatibility, this depends on the platform (AVFoundation on iOS/macOS, ExoPlayer on Android, and the browser on the web). You can check the compatibility lists in the documentation for each extension ([Video Player](https://pub.dev/packages/video_player) and [Audio Players](https://pub.dev/packages/audioplayers)).

Other mobile and cross-platform development technologies worth mentioning in the context of multimedia development include React Native, which is quite popular but relies on native plugins for multimedia playback, and Unity, which, although primarily focused on video game development, also allows us to create multimedia applications.

---

# 2. Managing Audio Content with Audioplayers

### Introduction to Audioplayers

The audioplayers library is one of the most widely used libraries in Flutter for playing audio in different formats. It offers a comprehensive set of features, including audio playback from a local file, a remote URL, or even raw audio bytes. It also allows us to pause, stop, resume, and seek through multimedia content, as well as listen to playback events.

### Main Features

- Compatibility with popular audio formats such as MP3, WAV, and AAC (although this depends on the platform).
- Basic controls: Play, pause, stop, resume, and volume adjustment.
- Seeking: Allows users to jump to a specific point in the audio.
- Playback events: Handles events such as "started", "paused", "stopped", etc.
- Background audio management, in combination with other plugins.

### Other Audio Playback Extensions

If you need a more powerful library, although with a more complex API, you can explore the possibilities offered by Just Audio. It provides better playlist management, HTTP header customization, background playback, and more.

### Installing the Library

To use audioplayers in a Flutter project, add it to the dependencies section of the `pubspec.yaml` file:

```yaml
dependencies:
  audioplayers: ^6.5.1
```

Then run the following command to install the dependencies:

```bash
flutter pub get
```

Remember that we can also add and install the dependency without editing the file directly:

```bash
flutter pub add audioplayers
```

### Basic Usage of the Audioplayers Library

The main class in this library is `AudioPlayer`, which allows us to control audio playback. Let's look at its main methods:

**Initialize the player:**

```dart
final player = AudioPlayer();
```

**Play a file from a URL:**

```dart
await player.play(UrlSource('https://example.com/audio.mp3'));
```

**Audio sources**

In addition to URLs, we can play audio from:

- The Assets folder, using `AssetSource`.
- A file on the device, using `DeviceFileSource`.
- A byte stream, using `BytesSource`.

You can find more information in the official documentation.

**Pause playback:**

```dart
await player.pause();
```

**Stop playback:**

```dart
await player.stop();
```

**Control the volume:**

```dart
await player.setVolume(0.5); // Volume between 0.0 and 1.0
```

**Jump to a specific position (seek):**

```dart
await player.seek(Duration(seconds: 30));
```

**Listen to playback state events:**

```dart
player.onPlayerStateChanged.listen((PlayerState state) {
  // Here we handle playback states such as playing, paused, etc.
  // You can find the available states at:
  // https://pub.dev/documentation/audioplayers/latest/audioplayers/PlayerState.html
});
```

### Complete Example Using Audioplayers

Let's look at a complete example that plays audio from a URL and provides basic playback controls, including play, pause, stop, and a progress bar.

```dart
import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';

// This widget is a stateful widget.
class AudioPlayerExample extends StatefulWidget {
  const AudioPlayerExample({super.key});

  @override
  _AudioPlayerExampleState createState() => _AudioPlayerExampleState();
}

class _AudioPlayerExampleState extends State<AudioPlayerExample> {
  // Create the player.
  final player = AudioPlayer();

  // Initialization.
  bool isPlaying = false;
  Duration currentPosition = Duration.zero;
  Duration totalDuration = Duration.zero;

  @override
  void initState() {
    super.initState();

    // Set the total audio duration. When the track is loaded,
    // this event is triggered so we know how long the audio is.
    player.onDurationChanged.listen((Duration duration) {
      setState(() {
        totalDuration = duration;
      });
    });

    // Update the current playback position.
    // Whenever the playback position changes, the current state
    // is updated so that the slider changes automatically.
    player.onPositionChanged.listen((Duration position) {
      setState(() {
        currentPosition = position;
      });
    });

    // Listen for playback state changes and update the isPlaying variable.
    // Whenever the state changes, this callback is triggered.
    // If the received state is "playing", isPlaying will be true;
    // otherwise, it will be false.
    player.onPlayerStateChanged.listen((PlayerState state) {
      setState(() {
        isPlaying = state == PlayerState.playing;
      });
    });
  }

  @override
  void dispose() {
    player.dispose(); // Release resources when the widget is destroyed.
    super.dispose();
  }

  void playAudio() async {
    await player.play(UrlSource(
        'https://ia802202.us.archive.org/7/items/acdc-high-voltage/ACDC%20-%20High%20Voltage/High%20Voltage/09%20High%20Voltage.mp3'));
  }

  void pauseAudio() async {
    await player.pause();
  }

  void stopAudio() async {
    await player.stop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Audio Example")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Slider(
              // Slider widget documentation:
              // https://api.flutter.dev/flutter/material/Slider-class.html
              min: 0,
              max: totalDuration.inSeconds.toDouble(),
              value: currentPosition.inSeconds.toDouble(),
              onChanged: (value) async {
                final position = Duration(seconds: value.toInt());
                await player.seek(position);
              },
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(formatDuration(currentPosition)),
                Text(formatDuration(totalDuration)),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  icon: Icon(isPlaying ? Icons.pause : Icons.play_arrow),
                  onPressed: isPlaying ? pauseAudio : playAudio,
                  iconSize: 48,
                ),
                IconButton(
                  icon: const Icon(Icons.stop),
                  onPressed: stopAudio,
                  iconSize: 48,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // Helper method to display the duration.
  String formatDuration(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    final minutes = twoDigits(duration.inMinutes.remainder(60));
    final seconds = twoDigits(duration.inSeconds.remainder(60));
    return '$minutes:$seconds';
  }
}
```

---

# 3. Managing Video Content with Video Player

### Introduction to video_player

The video_player library is one of the most widely used options in Flutter for playing video content, both from local files and remote URLs. It allows videos to be integrated easily, with basic controls such as play, pause, and stop. It can also be combined with other widgets to customize the user interface.

### Main Features

- Video playback from local or remote sources.
- Basic playback controls such as play, pause, seek, and stop.
- Playback Events: Allows us to listen to playback events ("started", "paused", "completed").
- Configuration of playback speed, looping, etc.
- Compatibility with common video formats (MP4, HLS, etc.), depending on the platform (AVPlayer/ExoPlayer/browser).

### Installing the Library

To use video_player in a Flutter project, first add it to the dependencies section of the `pubspec.yaml` file:

```yaml
dependencies:
  video_player: ^2.10.0
```

After adding the library, run the following command to install it:

```bash
flutter pub get
```

Alternatively, we can install and download it directly using:

```bash
flutter pub add video_player
```

### Basic Usage of the video_player Library

As we will see, using the video_player library is very similar to using the audioplayers library discussed in the previous section.

**Initialize the video controller:**

```dart
final VideoPlayerController _controller = VideoPlayerController.networkUrl(
  Uri.parse('https://example.com/video.mp4')
);
```

Here, we have loaded a video from the Internet, but we can also use other sources, such as assets or local files (you can find more information in the controller documentation).

**Load the video:** Before playing the video, it must be initialized.

```dart
await _controller.initialize();
```

**Play and pause the video:**

```dart
_controller.play();
_controller.pause();
```

**Stop the video and release resources:**

```dart
_controller.dispose();
```

**Seek to a specific position:**

```dart
_controller.seekTo(Duration(seconds: 30));
```

**Listen for video state events:**

```dart
_controller.addListener(() {
  setState(() {
    // Here we can monitor the video state or current position.
  });
});
```

### Complete Example Using video_player

Let's look at a complete example of a Flutter application that plays a video from a URL, with basic controls such as play, pause, and a progress bar.

```dart
import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

class VideoPlayerExample extends StatefulWidget {
  @override
  _VideoPlayerExampleState createState() => _VideoPlayerExampleState();
}

class _VideoPlayerExampleState extends State<VideoPlayerExample> {
  late VideoPlayerController _controller;
  bool isPlaying = false;

  @override
  void initState() {
    super.initState();

    // Initialize the controller with a remote video.
    _controller = VideoPlayerController.networkUrl(
      Uri.parse('https://example.com/video.mp4')
    )..initialize().then((_) {
        setState(() {}); // Update the UI when the video is initialized.
      });

    // Listen for state changes to update the play/pause button.
    _controller.addListener(() {
      setState(() {
        isPlaying = _controller.value.isPlaying;
      });
    });
  }

  @override
  void dispose() {
    _controller.dispose(); // Release resources when the widget is destroyed.
    super.dispose();
  }

  void playVideo() {
    _controller.play();
  }

  void pauseVideo() {
    _controller.pause();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Video Player')),
      body: Center(
        child: _controller.value.isInitialized
            ? Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  AspectRatio(
                    aspectRatio: _controller.value.aspectRatio,
                    child: VideoPlayer(_controller),
                  ),
                  VideoProgressIndicator(
                    _controller,
                    allowScrubbing: true,
                    colors: VideoProgressColors(
                      playedColor: Colors.blue,
                      bufferedColor: Colors.grey,
                      backgroundColor: Colors.black,
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      IconButton(
                        icon: Icon(isPlaying ? Icons.pause : Icons.play_arrow),
                        onPressed: isPlaying ? pauseVideo : playVideo,
                        iconSize: 48,
                      ),
                    ],
                  ),
                ],
              )
            : CircularProgressIndicator(),
      ),
    );
  }
}
```

Let's look at some details of the code:

- **AspectRatio and VideoPlayer**: Display the video using the correct aspect ratio based on the loaded video.
- **VideoProgressIndicator**: Displays a progress bar that allows users to seek through the video, with color indicators for playback progress, buffering, and the background.
- **Play/Pause Button**: Switches between playing and pausing the video according to its current state.
- **Resource Management**: Ensures that the controller is disposed of when the widget is destroyed, preventing memory leaks.

---

# 4. Image and Video Capture

## Capturing and Processing Multimedia Data

### Introduction

Multimedia capture is an essential feature in many modern applications, allowing users to take photos, record videos, or scan documents directly using their device's camera.

In Flutter, we can implement these features using the camera library, which allows us to capture images and videos, and the image_picker library, which allows users to select multimedia files from their gallery.

### Main Libraries

- `camera`: To access and use the device's camera.
- `image_picker`: To access images or videos stored in the user's gallery.

### Installing the Libraries

Add both libraries to the `pubspec.yaml` file:

```yaml
dependencies:
  camera: ^0.11.3
  image_picker: ^1.2.0
```

Then run `flutter pub get` to install them.

### Using the camera Library to Capture Images and Videos

To use the camera library for image and video capture, follow these steps:

**Initialize the camera controller:**

```dart
CameraController _controller = CameraController(
  cameras[0], // Main or rear camera.
  ResolutionPreset.high,
);
```

### Android Considerations (CameraX Backend)

On Android, the camera package uses CameraX by default (`camera_android_camerax`) because it is the most compatible and actively maintained implementation.

Some recommendations when using this library:

- Keep the package updated to a recent version (`camera ^0.11.x`) and avoid forcing `dependency_overrides` to use older camera_android versions.
- Manage the application lifecycle: pause and restart the camera when the app moves to the background and returns to the foreground (`didChangeAppLifecycleState`). This prevents freezes and resource-busy errors.
- Preview the camera: To ensure a good user experience, you should generally provide a live preview while users prepare to capture an image or video.

```dart
@override
void initState() {
  super.initState();
  _initializeCamera();
}

void _initializeCamera() async {
  _controller = CameraController(cameras[0], ResolutionPreset.high);
  await _controller.initialize();
  setState(() {}); // Update the UI when the camera is ready.
}
```

### Capturing Images

```dart
void captureImage() async {
  try {
    final image = await _controller.takePicture();
    print('Image saved at: ${image.path}');
  } catch (e) {
    print('Error capturing image: $e');
  }
}
```

### Recording Videos

```dart
void startRecording() async {
  try {
    await _controller.startVideoRecording();
    print('Recording started');
  } catch (e) {
    print('Error starting recording: $e');
  }
}

void stopRecording() async {
  try {
    final video = await _controller.stopVideoRecording();
    print('Video saved at: ${video.path}');
  } catch (e) {
    print('Error stopping recording: $e');
  }
}
```

### Platform Notes and Permissions

**Android (13+):** image_picker uses the system Photo Picker when the device and `targetSdkVersion` allow it (SDK 33 or later). Storage permissions are not required to select photos or videos.

To open the camera using image_picker, you must include the appropriate permissions in the `AndroidManifest.xml` file.

Specifically:

- Add `CAMERA` and, if recording video with sound, `RECORD_AUDIO`.
- You do not need to add `READ_EXTERNAL_STORAGE` or `WRITE_EXTERNAL_STORAGE` for recent SDK versions.

**iOS (14+):** The SDK uses PHPicker to select files, providing a modern selection experience with improved privacy.

In all cases, declare the following permissions in `Info.plist`:

- `NSPhotoLibraryUsageDescription` and, if saving to the photo library, `NSPhotoLibraryAddUsageDescription`.
- `NSCameraUsageDescription` to take photos or videos.
- `NSMicrophoneUsageDescription` if recording audio with video.

### Using the image_picker Library to Select Images from the Gallery

Using image_picker is simpler and useful for applications where users can select photos or videos that already exist on their devices.

**Select an image:**

```dart
Future<void> pickImage() async {
  final picker = ImagePicker();
  final img = await picker.pickImage(source: ImageSource.gallery);

  if (img != null) {
    print('Selected image: ${img.path}');
  }
}
```

**Select a video:**

```dart
Future<void> pickVideo() async {
  final picker = ImagePicker();
  final video = await picker.pickVideo(source: ImageSource.gallery);

  if (video != null) {
    print('Selected video: ${video.path}');
  }
}
```

### Basic Image Processing

After capturing or selecting an image, we can perform basic processing using libraries such as image. For example, we can resize or rotate an image.

Install the image library in `pubspec.yaml`:

```yaml
dependencies:
  image: ^3.0.0
```

**Resizing an image:**

```dart
import 'dart:io';
import 'package:image/image.dart' as img;

void resizeImage(String path) async {
  final file = File(path);
  final originalImage = img.decodeImage(await file.readAsBytes());
  final resizedImage = img.copyResize(originalImage!, width: 300, height: 300);

  final resizedPath = path.replaceFirst('.jpg', '_resized.jpg');
  await File(resizedPath).writeAsBytes(img.encodeJpg(resizedImage));
  print('Resized image saved at: $resizedPath');
}
```

**Applying other effects (such as rotation):**

```dart
void rotateImage(String path) async {
  final file = File(path);
  final originalImage = img.decodeImage(await file.readAsBytes());
  final rotatedImage = img.copyRotate(originalImage!, 90);

  final rotatedPath = path.replaceFirst('.jpg', '_rotated.jpg');
  await File(rotatedPath).writeAsBytes(img.encodeJpg(rotatedImage));
  print('Rotated image saved at: $rotatedPath');
}
```

### Complete Example of an Application for Capturing and Selecting Images

Let's look at a complete example with the following features:

- **Camera capture**: Allows users to take photos using the camera.
- **Gallery selection**: Loads images from the gallery.
- **Camera preview**: Displays a live camera preview and the selected image.

```dart
import 'package:flutter/material.dart';
import 'package:camera/camera.dart';
import 'package:image_picker/image_picker.dart';

class MediaCaptureExample extends StatefulWidget {
  @override
  _MediaCaptureExampleState createState() => _MediaCaptureExampleState();
}

class _MediaCaptureExampleState extends State<MediaCaptureExample> {
  late CameraController _cameraController;
  final ImagePicker _picker = ImagePicker();
  XFile? _imageFile;

  @override
  void initState() {
    super.initState();
    _initializeCamera();
  }

  void _initializeCamera() async {
    final cameras = await availableCameras();
    _cameraController = CameraController(cameras[0], ResolutionPreset.high);
    await _cameraController.initialize();
    setState(() {});
  }

  Future<void> captureImage() async {
    final image = await _cameraController.takePicture();
    setState(() {
      _imageFile = image;
    });
  }

  Future<void> pickImage() async {
    final img = await _picker.pickImage(source: ImageSource.gallery);
    setState(() {
      _imageFile = img;
    });
  }

  @override
  void dispose() {
    _cameraController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Multimedia Capture and Processing')),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (_cameraController.value.isInitialized)
            AspectRatio(
              aspectRatio: _cameraController.value.aspectRatio,
              child: CameraPreview(_cameraController),
            ),
          SizedBox(height: 10),
          if (_imageFile != null)
            Image.file(File(_imageFile!.path), width: 300, height: 300),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                onPressed: captureImage,
                child: Text('Capture Image'),
              ),
              SizedBox(width: 10),
              ElevatedButton(
                onPressed: pickImage,
                child: Text('Select Image'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
```

---

# 5. Animations

Let's begin exploring animations in Flutter, where we will learn how to implement basic animations to improve interactivity and the user experience in applications.

As we will see, Flutter offers a wide variety of classes and widgets for creating smooth and customized animations.

## Animations in Flutter

### Introduction

Animations help make user interfaces more dynamic and attractive. With Flutter, animations can be implemented efficiently while maintaining application performance.

Animations can be applied to any widget, and Flutter provides several options for creating custom animations.

### Types of Animations in Flutter

- **Implicit Animations**: Easy to use and based on widgets that automatically animate changes to properties such as size, color, or opacity.
- **Controlled Animations**: Allow more specific control over animation behavior through controllers (`AnimationController`). They are ideal for complex or customized animations.

### 1. Implicit Animations

Implicit animations are easy to implement and are designed for gradual property changes.

The most common widgets for this type of animation include:

- `AnimatedContainer`: Animates property changes such as size, color, or shape.
- `AnimatedOpacity`: Animates a widget's opacity.
- `AnimatedAlign`: Animates the position of a widget within a container.

**Example using AnimatedContainer:**

```dart
import 'package:flutter/material.dart';

class AnimatedContainerExample extends StatefulWidget {
  @override
  _AnimatedContainerExampleState createState() => _AnimatedContainerExampleState();
}

class _AnimatedContainerExampleState extends State<AnimatedContainerExample> {
  bool _isExpanded = false;

  void _toggleContainer() {
    setState(() {
      _isExpanded = !_isExpanded;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Implicit Animation')),
      body: Center(
        child: GestureDetector(
          onTap: _toggleContainer,
          child: AnimatedContainer(
            duration: Duration(seconds: 1),
            curve: Curves.easeInOut,
            width: _isExpanded ? 200 : 100,
            height: _isExpanded ? 200 : 100,
            color: _isExpanded ? Colors.blue : Colors.red,
            child: Center(
              child: Text(
                "Tap me!",
                style: TextStyle(color: Colors.white),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
```

This example uses AnimatedContainer to change the size and color when the container is clicked.

You can try it in the following Gist:

https://dartpad.dev/?id=3d7015a906125fe2f1aa9cd5e5be99e0

### 2. Controlled Animations

Controlled animations are ideal for creating animations with greater precision. They use `AnimationController` and allow us to control timing, repetition, interpolation, and other advanced features.

Main components of controlled animations:

- `AnimationController`: Controls the duration, speed, and state of the animation.
- `Curves`: Determines the animation speed at different stages, such as `Curves.easeIn`, `Curves.bounceIn`, etc.
- `Tween`: Defines the initial and final values of the animation.

**Example using AnimationController and Tween:**

```dart
import 'package:flutter/material.dart';

class ControlledAnimationExample extends StatefulWidget {
  @override
  _ControlledAnimationExampleState createState() => _ControlledAnimationExampleState();
}

class _ControlledAnimationExampleState extends State<ControlledAnimationExample>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: Duration(seconds: 2),
      vsync: this,
    );

    _animation = Tween<double>(begin: 0, end: 300).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );

    _controller.repeat(reverse: true); // Repeating animation.
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Controlled Animation')),
      body: Center(
        child: AnimatedBuilder(
          animation: _animation,
          builder: (context, child) {
            return Container(
              width: _animation.value,
              height: _animation.value,
              color: Colors.blue,
              child: Center(child: Text('Controlled Animation')),
            );
          },
        ),
      ),
    );
  }
}
```

In this example, `_controller` repeatedly runs the animation, continuously expanding and contracting the Container.

### 3. Animations with Hero

Flutter also provides the Hero widget to animate the transition of an element between two screens.

This type of animation is useful for creating visually appealing effects when moving from one view to another, for example, zooming in on an image to display its details on a new screen.

**Example using Hero:**

```dart
import 'package:flutter/material.dart';

class HeroAnimationExample extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Hero Animation')),
      body: Center(
        child: GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => HeroDetailScreen(),
              ),
            );
          },
          child: Hero(
            tag: 'hero-image',
            child: Container(
              width: 100,
              height: 100,
              color: Colors.red,
              child: Center(
                child: Text('Tap me'),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class HeroDetailScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Details')),
      body: Center(
        child: Hero(
          tag: 'hero-image',
          child: Container(
            width: 300,
            height: 300,
            color: Colors.red,
          ),
        ),
      ),
    );
  }
}
```

In this example, when the container on the initial screen is tapped, the element smoothly transitions to the detail screen using a zoom effect.

### 4. Complex Animations with Rive or Lottie

For more advanced and detailed animations, such as animated icons or moving illustrations, we can use external tools such as Rive or Lottie.

**Lottie for Flutter**

Add Lottie to `pubspec.yaml`:

```yaml
dependencies:
  lottie: ^1.4.3
```

**Load a JSON animation:**

```dart
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class LottieAnimationExample extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Lottie Animation')),
      body: Center(
        child: Lottie.asset('assets/animations/sample_animation.json'),
      ),
    );
  }
}
```

With Lottie, we can download animations from websites such as LottieFiles and easily add them to our applications.

### Summary

With these examples, students have learned about:

1. **Implicit Animations**: Simple property changes with smooth transitions.
2. **Controlled Animations**: Allow precise control over each stage of an animation.
3. **Hero Animation**: Used to create smooth transitions between views.
4. **Lottie**: Allows high-quality vector animations to be incorporated from JSON files.

---

# 6. Practical Activity: Multimedia Application with Four Screens

> **ACTIVITY:** Design and develop a Flutter application with **four screens**, navigable through buttons using `go_router`, and with animations between screens using each type of animation if possible.

The application must demonstrate the use of the multimedia libraries covered in this unit.

### Screen 1: Audio Player

Create a screen that allows users to play audio using the `audioplayers` library.

The screen must include:

- An audio player connected to an audio file available through a URL.
- A Play/Pause button.
- A Stop button.
- A progress bar showing the current playback position.
- A way to navigate to the other screens.

### Screen 2: Video Player

Create a screen that allows users to play videos using the `video_player` library.

The screen must include:

- A video loaded from a URL.
- A video preview with the correct aspect ratio.
- A Play/Pause button.
- A progress indicator that allows users to seek through the video.
- A way to navigate to the other screens.

### Screen 3: Media Capture

Create a screen that allows users to capture multimedia content using the device's camera.

The screen must include:

- A live camera preview.
- A button to take a photograph.
- A button to start video recording.
- A button to stop video recording.
- A button to navigate to the captured media screen.

You can use the `camera` library to implement these features.

### Screen 4: Captured Media

Create a screen that displays the multimedia content captured on the previous screen.

The screen must include:

- A preview of the captured photograph, if available.
- A video preview or playback option for the recorded video, if available.
- A message indicating when no multimedia content has been captured yet.
- A button to return to the capture screen.
- Navigation buttons to access the Audio Player and Video Player screens.

### Navigation with go_router

Use the `go_router` library to manage navigation between the four screens.

Add the dependency to `pubspec.yaml`:

```yaml
dependencies:
  go_router: ^latest
```

Configure the router with four routes:

- `/audio`: Audio Player screen.
- `/video`: Video Player screen.
- `/capture`: Media Capture screen.
- `/gallery`: Captured Media screen.

The application must start on the Audio Player screen.

Use buttons with `context.go()` to navigate between screens.

### Requirements

1. The application must contain exactly four main screens.
2. Navigation between screens must be implemented using `go_router`.
3. Each screen must have a clear and functional interface.
4. Audio and video playback must work correctly.
5. The camera must allow users to capture photographs and record videos.
6. Captured media must remain accessible when navigating between screens.
7. Resources such as audio players, video controllers, and camera controllers must be properly released when they are no longer needed.
8. Make the transition between screens animated, using one or more of the mechanisms studied in this unit (each type if possible).

**Deliverable:** A working Flutter application implementing all four screens and demonstrating the multimedia features covered in this unit, as well as a memory document of the process.