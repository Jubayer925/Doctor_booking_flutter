import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:video_player/video_player.dart';
import '../../../../../helpers/toast.dart'; // use your ToastUtil

class VideoPlayerScreen extends StatefulWidget {
  final String url;
  const VideoPlayerScreen({Key? key, required this.url}) : super(key: key);

  @override
  State<VideoPlayerScreen> createState() => _VideoPlayerScreenState();
}

class _VideoPlayerScreenState extends State<VideoPlayerScreen> {
  late VideoPlayerController _controller;
  bool _isInitialized = false;
  bool _isFullScreen = false;

  @override
  void initState() {
    super.initState();
    _initializeVideo();
  }

  Future<void> _initializeVideo() async {
    try {
      _controller = VideoPlayerController.networkUrl(Uri.parse(widget.url));

      await _controller.initialize();
      if (!mounted) return;

      setState(() => _isInitialized = true);
      _controller.play();

      // Optional: listen for errors during playback
      _controller.addListener(() {
        if (_controller.value.hasError) {
          ToastUtil.showShortToast("Video playback error");
          if (mounted) Navigator.of(context).pop();
        }
      });
    } catch (e) {
      if (mounted) {
        ToastUtil.showShortToast("Video not found or URL invalid");
        Navigator.of(context).pop();
      }
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    _exitFullScreen();
    super.dispose();
  }

  void _toggleFullScreen() {
    if (_isFullScreen) {
      _exitFullScreen();
    } else {
      _enterFullScreen();
    }
    setState(() => _isFullScreen = !_isFullScreen);
  }

  void _enterFullScreen() {
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
    ]);
  }

  void _exitFullScreen() {
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: !_isFullScreen ? AppBar(title: const Text("Video Player")) : null,
      backgroundColor: Colors.black,
      body: Center(
        child: _isInitialized
            ? Stack(
          children: [
            Center(
              child: AspectRatio(
                aspectRatio: _controller.value.aspectRatio,
                child: VideoPlayer(_controller),
              ),
            ),

            // Fullscreen toggle button
            Positioned(
              bottom: 16,
              right: 16,
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.black54,
                  shape: BoxShape.circle,
                ),
                child: IconButton(
                  icon: Icon(
                    _isFullScreen
                        ? Icons.fullscreen_exit
                        : Icons.fullscreen,
                    size: 28,
                    color: Colors.white,
                  ),
                  onPressed: _toggleFullScreen,
                ),
              ),
            ),

            // Portrait controls only
            if (!_isFullScreen) _buildPortraitControls(),
          ],
        )
            : const CircularProgressIndicator(color: Colors.grey),
      ),
    );
  }

  Widget _buildPortraitControls() {
    return Positioned(
      bottom: 80,
      left: 0,
      right: 0,
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(
                icon: const Icon(Icons.replay_10, color: Colors.white),
                onPressed: () {
                  final pos = _controller.value.position -
                      const Duration(seconds: 10);
                  _controller.seekTo(
                      pos < Duration.zero ? Duration.zero : pos);
                },
              ),
              IconButton(
                icon: Icon(
                  _controller.value.isPlaying
                      ? Icons.pause
                      : Icons.play_arrow,
                  color: Colors.white,
                ),
                onPressed: () {
                  setState(() {
                    _controller.value.isPlaying
                        ? _controller.pause()
                        : _controller.play();
                  });
                },
              ),
              IconButton(
                icon: const Icon(Icons.forward_10, color: Colors.white),
                onPressed: () {
                  final pos = _controller.value.position +
                      const Duration(seconds: 10);
                  _controller.seekTo(pos);
                },
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Volume: ${(_controller.value.volume * 100).round()}%",
                style: const TextStyle(color: Colors.white, fontSize: 16),
              ),
              IconButton(
                icon: const Icon(Icons.volume_down, color: Colors.white),
                onPressed: () {
                  double newVolume =
                  (_controller.value.volume - 0.1).clamp(0.0, 1.0);
                  _controller.setVolume(newVolume);
                  setState(() {});
                },
              ),
              IconButton(
                icon: const Icon(Icons.volume_up, color: Colors.white),
                onPressed: () {
                  double newVolume =
                  (_controller.value.volume + 0.1).clamp(0.0, 1.0);
                  _controller.setVolume(newVolume);
                  setState(() {});
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}
