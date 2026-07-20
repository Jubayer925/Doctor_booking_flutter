
import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:just_audio/just_audio.dart';

/// ---------------------------------------------------------------------------
///  VoicePreviewWidget – preview any audio file (AAC, M4A, MP3, WAV …)
/// ---------------------------------------------------------------------------
class VoicePreviewWidget extends StatefulWidget {
  /// Full path of the recorded audio file (any format supported by just_audio)
  final String filePath;

  /// Called when the user taps the red **X** button
  final VoidCallback onCancel;

  const VoicePreviewWidget({
    Key? key,
    required this.filePath,
    required this.onCancel,
  }) : super(key: key);

  @override
  State<VoicePreviewWidget> createState() => _VoicePreviewWidgetState();
}

class _VoicePreviewWidgetState extends State<VoicePreviewWidget>
    with SingleTickerProviderStateMixin {
  // ────────────────────────────────────────────────────────────────────────
  // Audio handling
  // ────────────────────────────────────────────────────────────────────────
  final AudioPlayer _player = AudioPlayer();
  bool _isPlaying = false;
  bool _isLoading = true;
  bool _hasError = false;
  Duration _duration = Duration.zero;
  Duration _position = Duration.zero;

  // ────────────────────────────────────────────────────────────────────────
  // Wave animation (used only while playing)
  // ────────────────────────────────────────────────────────────────────────
  late final AnimationController _waveController;

  @override
  void initState() {
    super.initState();
    _waveController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    )..repeat(reverse: true);

    _setupPlayer();
  }

  // -------------------------------------------------------------------------
  // Player setup – **no extension check**
  // -------------------------------------------------------------------------
  Future<void> _setupPlayer() async {
    try {
      setState(() {
        _isLoading = true;
        _hasError = false;
      });

      final file = File(widget.filePath);
      if (!await file.exists()) throw Exception('File not found');
      final stat = await file.stat();
      if (stat.size == 0) throw Exception('Empty file');

      await _player.setAudioSource(AudioSource.uri(Uri.file(widget.filePath)));
      _duration = _player.duration ?? Duration.zero;

      // ---- playback state -------------------------------------------------
      _player.playerStateStream.listen((state) {
        if (!mounted) return;
        setState(() {
          _isPlaying = state.playing;
          if (state.processingState == ProcessingState.completed) {
            _isPlaying = false;
            _position = Duration.zero;
          }
        });

        if (state.playing) {
          _waveController.repeat(reverse: true);
        } else {
          _waveController.stop();
        }
      });

      // ---- position updates -----------------------------------------------
      _player.positionStream.listen((pos) {
        if (mounted) setState(() => _position = pos);
      });

      // ---- error handling -------------------------------------------------
      _player.playbackEventStream.listen((_) {}, onError: (e, _) {
        debugPrint('Playback error: $e');
        if (mounted) {
          setState(() {
            _hasError = true;
            _isLoading = false;
          });
        }
        _showError('Playback error');
      });

      setState(() => _isLoading = false);
    } catch (e) {
      debugPrint('Setup error: $e');
      setState(() {
        _hasError = true;
        _isLoading = false;
      });
      _showError('Failed to load audio');
    }
  }

  void _showError(String msg) {
    Fluttertoast.showToast(
      msg: msg,
      toastLength: Toast.LENGTH_LONG,
      gravity: ToastGravity.BOTTOM,
      backgroundColor: Colors.red,
      textColor: Colors.white,
    );
  }

  // -------------------------------------------------------------------------
  // Play / Pause toggle
  // -------------------------------------------------------------------------
  Future<void> _togglePlayback() async {
    if (_hasError || _isLoading) return;
    try {
      if (_isPlaying) {
        await _player.pause();
      } else {
        if (_position >= _duration) await _player.seek(Duration.zero);
        await _player.play();
      }
    } catch (e) {
      debugPrint('Toggle error: $e');
      _showError('Playback error');
    }
  }

  // -------------------------------------------------------------------------
  // Helpers
  // -------------------------------------------------------------------------
  String _format(Duration d) {
    final m = d.inMinutes.remainder(60).toString().padLeft(2, '0');
    final s = d.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  Future<void> _retry() async => _setupPlayer();

  @override
  void dispose() {
    _player.stop();
    _player.dispose();
    _waveController.dispose();
    super.dispose();
  }

  // -------------------------------------------------------------------------
  // UI
  // -------------------------------------------------------------------------
  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: BoxConstraints(maxWidth: 320.w),
      child: Container(
        margin: EdgeInsets.only(bottom: 8.h),
        padding: EdgeInsets.all(12.w),
        decoration: BoxDecoration(
          color: Colors.purple.shade50,
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(color: Colors.purple.shade200),
        ),
        child: _isLoading
            ? _buildLoading()
            : _hasError
            ? _buildError()
            : _buildPlayer(),
      ),
    );
  }

  // -------------------------------------------------------------------------
  // Loading UI
  // -------------------------------------------------------------------------
  Widget _buildLoading() {
    return Row(
      children: [
        _circleButton(icon: Icons.play_arrow, color: Colors.purple, onPressed: null),
        SizedBox(width: 12.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Loading audio…',
                style: TextStyle(
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w500,
                  color: Colors.purple.shade800,
                ),
              ),
              SizedBox(height: 4.h),
              LinearProgressIndicator(
                backgroundColor: Colors.purple.shade200,
                valueColor: const AlwaysStoppedAnimation<Color>(Colors.purple),
                minHeight: 4.h,
                borderRadius: BorderRadius.circular(2.r),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // -------------------------------------------------------------------------
  // Error UI
  // -------------------------------------------------------------------------
  Widget _buildError() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Error loading audio',
                style: TextStyle(
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w500,
                  color: Colors.red.shade700,
                ),
              ),
              SizedBox(height: 4.h),
              Text(
                'Tap to retry',
                style: TextStyle(fontSize: 11.sp, color: Colors.grey.shade600),
              ),
            ],
          ),
        ),
        Row(
          children: [
            _circleButton(icon: Icons.refresh, color: Colors.purple, onPressed: _retry),
            SizedBox(width: 8.w),
            _circleButton(icon: Icons.close, color: Colors.red, onPressed: widget.onCancel),
          ],
        ),
      ],
    );
  }

  // -------------------------------------------------------------------------
  // Normal player UI – **always shows “Voice”**
  // -------------------------------------------------------------------------
  Widget _buildPlayer() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ───── Play / Pause + “Voice” label ─────
        _circleButton(
          icon: _isPlaying ? Icons.pause : Icons.play_arrow,
          color: Colors.purple.shade800,
          onPressed: _togglePlayback,
          // extra: const Text(
          //   'Voice',
          //   style: TextStyle(
          //     fontSize: 8,
          //     fontWeight: FontWeight.bold,
          //     color: Colors.purple,
          //   ),
          // ),
        ),

        SizedBox(width: 12.w),

        // ───── Progress + Time ─────
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Voice Message – Tap Send to send',
                style: TextStyle(
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w500,
                  color: Colors.purple.shade800,
                ),
              ),
              SizedBox(height: 4.h),

              // ---- Fixed-height progress line (no IntrinsicHeight) ----
              SizedBox(
                height: 20.h, // enough room for the two lines of text + bar
                child: Row(
                  children: [
                    Text(
                      _format(_position),
                      style: TextStyle(fontSize: 11.sp, color: Colors.purple.shade600),
                    ),
                    SizedBox(width: 8.w),

                    // ---- Progress bar – now takes *all* remaining space ----
                    Expanded(
                      child: Container(
                        height: 4.h,
                        decoration: BoxDecoration(
                          color: Colors.purple.shade200,
                          borderRadius: BorderRadius.circular(2.r),
                        ),
                        child: LayoutBuilder(
                          builder: (context, constraints) {
                            final progress = _duration.inMilliseconds > 0
                                ? _position.inMilliseconds / _duration.inMilliseconds
                                : 0.0;
                            return Stack(
                              children: [
                                AnimatedContainer(
                                  duration: const Duration(milliseconds: 100),
                                  width: progress * constraints.maxWidth,
                                  decoration: BoxDecoration(
                                    color: Colors.purple,
                                    borderRadius: BorderRadius.circular(2.r),
                                  ),
                                ),
                              ],
                            );
                          },
                        ),
                      ),
                    ),

                    SizedBox(width: 8.w),
                    Text(
                      _format(_duration),
                      style: TextStyle(fontSize: 11.sp, color: Colors.purple.shade600),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),

        SizedBox(width: 8.w),

        // ───── Delete button ─────
        _circleButton(icon: Icons.close, color: Colors.red, onPressed: widget.onCancel),
      ],
    );
  }

  // -------------------------------------------------------------------------
  // Helper: circular button
  // -------------------------------------------------------------------------
  Widget _circleButton({
    required IconData icon,
    required Color color,
    VoidCallback? onPressed,
    Widget? extra,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        shape: BoxShape.circle,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            icon: AnimatedSwitcher(
              duration: const Duration(milliseconds: 200),
              child: Icon(icon, key: ValueKey(icon), size: 18.sp, color: color),
            ),
            onPressed: onPressed,
            padding: EdgeInsets.all(6.w),
          ),
          if (extra != null) extra,
        ],
      ),
    );
  }
}
