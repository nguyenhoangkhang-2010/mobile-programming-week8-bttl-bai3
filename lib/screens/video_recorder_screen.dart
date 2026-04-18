import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:video_player/video_player.dart';
import '../services/video_service.dart';
import '../managers/video_playback_manager.dart';

class VideoRecorderScreen extends StatefulWidget {
  const VideoRecorderScreen({super.key});

  @override
  State<VideoRecorderScreen> createState() => _VideoRecorderScreenState();
}

class _VideoRecorderScreenState extends State<VideoRecorderScreen> {
  final VideoService _videoService = VideoService();
  final VideoPlaybackManager _playbackManager = VideoPlaybackManager();

  Future<void> _handleVideoAction(ImageSource source) async {
    final videoFile = await _videoService.pickVideo(source);
    if (videoFile != null) {
      await _playbackManager.initialize(videoFile.path);
      setState(() {});
    }
  }

  @override
  void dispose() {
    _playbackManager.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Video Recorder & Playback"), centerTitle: true),
      body: Center(
        child: Column(
          children: [
            Container(
              height: 350,
              width: double.infinity,
              margin: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: Colors.black12,
                borderRadius: BorderRadius.circular(15),
              ),
              child: _playbackManager.isInitialized
                  ? ClipRRect(
                      borderRadius: BorderRadius.circular(15),
                      child: AspectRatio(
                        aspectRatio: _playbackManager.controller!.value.aspectRatio,
                        child: VideoPlayer(_playbackManager.controller!),
                      ),
                    )
                  : const Center(child: Icon(Icons.video_library, size: 80, color: Colors.grey)),
            ),

            if (_playbackManager.isInitialized)
              ElevatedButton.icon(
                onPressed: () => setState(() => _playbackManager.togglePlay()),
                icon: Icon(_playbackManager.isPlaying ? Icons.pause : Icons.play_arrow),
                label: Text(_playbackManager.isPlaying ? "Pause" : "Play"),
              ),

            const Spacer(),

            _buildCustomButton(
              "Chọn video từ Gallery", 
              () => _handleVideoAction(ImageSource.gallery)
            ),
            const SizedBox(height: 15),
            _buildCustomButton(
              "Quay video từ Camera", 
              () => _handleVideoAction(ImageSource.camera)
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildCustomButton(String text, VoidCallback onPressed) {
    return OutlinedButton(
      style: OutlinedButton.styleFrom(
        fixedSize: const Size(280, 50),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
      ),
      onPressed: onPressed,
      child: Text(text, style: const TextStyle(fontSize: 16)),
    );
  }
}