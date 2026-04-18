import 'dart:io';
import 'package:video_player/video_player.dart';

class VideoPlaybackManager {
  VideoPlayerController? controller;

  Future<void> initialize(String path) async {
    await dispose();
    controller = VideoPlayerController.file(File(path));
    await controller!.initialize();
    controller!.setLooping(true);
  }

  void togglePlay() {
    if (isInitialized) {
      controller!.value.isPlaying ? controller!.pause() : controller!.play();
    }
  }

  bool get isInitialized => controller?.value.isInitialized ?? false;
  bool get isPlaying => controller?.value.isPlaying ?? false;

  Future<void> dispose() async {
    if (controller != null) {
      await controller!.dispose();
      controller = null;
    }
  }
}