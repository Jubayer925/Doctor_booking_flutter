import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:just_audio/just_audio.dart';

class VoiceMessagePlayer extends StatefulWidget {
  final String audioUrl;
  final String fileName;

  const VoiceMessagePlayer({
    Key? key,
    required this.audioUrl,
    required this.fileName,
  }) : super(key: key);

  @override
  State<VoiceMessagePlayer> createState() => _VoiceMessagePlayerState();
}

class _VoiceMessagePlayerState extends State<VoiceMessagePlayer>
    with AutomaticKeepAliveClientMixin {
  late final AudioPlayer _audioPlayer;
  bool _isPlaying = false;
  bool _isLoading = true;
  bool _hasError = false;
  Duration _duration = Duration.zero;
  Duration _position = Duration.zero;

  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();
    _audioPlayer = AudioPlayer()..setLoopMode(LoopMode.off);
    _setupAudioPlayer();

    _audioPlayer.playerStateStream.listen((state) {
      if (!mounted) return;
      setState(() {
        _isPlaying = state.playing;
        if (state.processingState == ProcessingState.completed) {
          _isPlaying = false;
          _position = Duration.zero;
        }
      });
    });
  }

  Future<void> _setupAudioPlayer() async {
    if (!mounted) return;
    setState(() {
      _isLoading = true;
      _hasError = false;
    });

    try {
      final duration = await _audioPlayer.setUrl(widget.audioUrl);
      if (!mounted) return;
      setState(() {
        _isLoading = false;
        _duration = duration ?? Duration.zero;
      });
    } catch (e) {
      print("Error loading audio: $e");
      if (!mounted) return;
      setState(() {
        _hasError = true;
        _isLoading = false;
      });
    }
  }

  Future<void> _togglePlayback() async {
    if (_isLoading || _hasError) return;

    try {
      if (_isPlaying) {
        await _audioPlayer.pause();
      } else {
        if (_position >= _duration && _duration > Duration.zero) {
          await _audioPlayer.seek(Duration.zero);
        }
        await _audioPlayer.play();
      }
    } catch (e) {
      print("Playback error: $e");
      if (!mounted) return;
      setState(() => _hasError = true);
    }
  }

  String _formatDuration(Duration d) {
    if (d.isNegative) return "00:00";
    final minutes = d.inMinutes.remainder(60).toString().padLeft(2, '0');
    final seconds = d.inSeconds.remainder(60).toString().padLeft(2, '0');
    return "$minutes:$seconds";
  }

  String _getFileExtension() {
    try {
      final uri = Uri.tryParse(widget.audioUrl);
      final path = uri?.path ?? widget.audioUrl;
      final ext = path.split('.').last.split('?').first.toUpperCase();
      return ext.length > 4 ? 'AUDIO' : ext;
    } catch (_) {
      return 'AUDIO';
    }
  }

  @override
  void dispose() {
    _audioPlayer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: Colors.purple.shade50,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: Colors.purple.shade200),
      ),
      child: Row(
        children: [
          // Play/Pause Button
          GestureDetector(
            onTap: _hasError ? _setupAudioPlayer : _togglePlayback,
            child: Container(
              width: 40.w,
              height: 40.h,
              decoration: BoxDecoration(
                color: Colors.purple.shade100,
                shape: BoxShape.circle,
              ),
              child: Center(
                child: _isLoading
                    ? SizedBox(
                  width: 20.w,
                  height: 20.h,
                  child: CircularProgressIndicator(
                    strokeWidth: 2.5,
                    valueColor: AlwaysStoppedAnimation<Color>(Colors.purple.shade700),
                  ),
                )
                    : _hasError
                    ? Icon(Icons.refresh, size: 20.sp, color: Colors.red.shade700)
                    : AnimatedSwitcher(
                  duration: const Duration(milliseconds: 200),
                  child: _isPlaying
                      ? Icon(Icons.pause,
                      key: const ValueKey('pause'),
                      size: 22.sp,
                      color: Colors.purple.shade800)
                      : Icon(Icons.play_arrow,
                      key: const ValueKey('play'),
                      size: 22.sp,
                      color: Colors.purple.shade800),
                ),
              ),
            ),
          ),

          SizedBox(width: 12.w),

          // Progress + Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Voice Message",
                  style: TextStyle(
                    fontSize: 13.sp,
                    fontWeight: FontWeight.w600,
                    color: Colors.purple.shade800,
                  ),
                ),
                SizedBox(height: 6.h),

                StreamBuilder<Duration>(
                  stream: _audioPlayer.positionStream,
                  builder: (context, positionSnapshot) {
                    final position = positionSnapshot.data ?? _position;
                    _position = position;

                    return StreamBuilder<Duration?>(
                      stream: _audioPlayer.durationStream,
                      builder: (context, durationSnapshot) {
                        final duration = durationSnapshot.data ?? _duration;
                        _duration = duration;

                        final progress = duration.inMilliseconds > 0
                            ? (position.inMilliseconds / duration.inMilliseconds).clamp(0.0, 1.0)
                            : 0.0;

                        return Column(
                          children: [
                            if (!_hasError) ...[
                              Padding(
                                padding: const EdgeInsets.only(right: 8.0),
                                child: Column(
                                  children: [
                                    Row(

                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          _formatDuration(position),
                                          style: TextStyle(fontSize: 11.sp, color: Colors.purple.shade700),
                                        ),
                                        SizedBox(width: 8.w),

                                        SizedBox(width: 8.w),
                                        Text(
                                          _formatDuration(duration),
                                          style: TextStyle(fontSize: 11.sp, color: Colors.purple.shade700),
                                        ),
                                      ],
                                    ),
                                    SizedBox(
                                      width: 200,
                                      child: LayoutBuilder(
                                        builder: (context, constraints) {
                                          final maxWidth = constraints.maxWidth;
                                          final filledWidth = (progress * maxWidth).clamp(0.0, maxWidth);
                                          final thumbLeft = (progress * maxWidth - 5.w).clamp(-5.w, maxWidth);

                                          return GestureDetector(
                                            behavior: HitTestBehavior.opaque,
                                            onTapDown: (details) => _seekOnTap(details, duration, maxWidth),
                                            onHorizontalDragUpdate: (details) => _seekOnDrag(details, duration, maxWidth),
                                            child: Container(
                                              height: 5.h,
                                              decoration: BoxDecoration(
                                                color: Colors.purple.shade200,
                                                borderRadius: BorderRadius.circular(3.r),
                                              ),
                                              child: Stack(
                                                children: [
                                                  // Filled Progress
                                                  AnimatedContainer(
                                                    duration: const Duration(milliseconds: 150),
                                                    width: filledWidth,
                                                    decoration: BoxDecoration(
                                                      color: Colors.purple.shade600,
                                                      borderRadius: BorderRadius.circular(3.r),
                                                    ),
                                                  ),
                                                  // Thumb
                                                  AnimatedPositioned(
                                                    duration: const Duration(milliseconds: 150),
                                                    left: thumbLeft,
                                                    top: 0,
                                                    bottom: 0,
                                                    child: Transform.translate(
                                                      offset: Offset(5.w, 0),
                                                      child: Center(
                                                        child: Container(
                                                          width: 10.w,
                                                          height: 10.h,
                                                          decoration: BoxDecoration(
                                                            color: Colors.purple.shade700,
                                                            shape: BoxShape.circle,
                                                            boxShadow: [
                                                              BoxShadow(
                                                                color: Colors.black26,
                                                                blurRadius: 3,
                                                                offset: Offset(0, 1),
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          );
                                        },
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(height: 4.h),
                              Text(
                                "${_getFileExtension()} • ${widget.fileName}",
                                style: TextStyle(fontSize: 10.sp, color: Colors.purple.shade600),
                              ),
                            ] else ...[
                              Row(
                                children: [
                                  Icon(Icons.error_outline, size: 14.sp, color: Colors.red.shade600),
                                  SizedBox(width: 4.w),
                                  Text(
                                    "Failed to load audio",
                                    style: TextStyle(fontSize: 11.sp, color: Colors.red.shade600),
                                  ),
                                ],
                              ),
                              SizedBox(height: 2.h),
                              GestureDetector(
                                onTap: _setupAudioPlayer,
                                child: Text(
                                  "Tap to retry",
                                  style: TextStyle(
                                    fontSize: 10.sp,
                                    color: Colors.purple.shade700,
                                    decoration: TextDecoration.underline,
                                  ),
                                ),
                              ),
                            ],
                          ],
                        );
                      },
                    );
                  },
                ),
              ],
            ),
          ),

          // File Badge
          Container(
            padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
            decoration: BoxDecoration(
              color: Colors.purple.shade200,
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: Text(
              _getFileExtension(),
              style: TextStyle(
                color: Colors.purple.shade800,
                fontSize: 10.sp,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _seekOnTap(TapDownDetails details, Duration duration, double maxWidth) async {
    if (duration.inMilliseconds == 0) return;
    final tapX = details.localPosition.dx.clamp(0.0, maxWidth);
    final ratio = tapX / maxWidth;
    final seekTo = duration * ratio;
    await _audioPlayer.seek(seekTo);
    if (!_isPlaying && !_hasError) {
      await _audioPlayer.play();
    }
  }

  void _seekOnDrag(DragUpdateDetails details, Duration duration, double maxWidth) async {
    if (duration.inMilliseconds == 0) return;
    final dragX = details.localPosition.dx.clamp(0.0, maxWidth);
    final ratio = dragX / maxWidth;
    final seekTo = duration * ratio;
    await _audioPlayer.seek(seekTo);
  }
}