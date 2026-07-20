import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:rxdart/rxdart.dart';
import 'package:image_picker/image_picker.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:weslley_brito/constants/app_constants.dart';
import 'package:weslley_brito/features/doctor/doctor_chat/handeler/chat_manager.dart';
import 'package:weslley_brito/features/doctor/doctor_chat/handeler/pdf_doc_handler.dart';
import 'package:weslley_brito/features/doctor/doctor_chat/handeler/video_image_handaler.dart';
import 'package:weslley_brito/features/doctor/doctor_chat/handeler/voice_record_handler.dart';
import 'package:weslley_brito/features/doctor/doctor_chat/model/GetChatModel.dart';
import 'package:weslley_brito/features/doctor/doctor_chat/widget/submit_review.dart';
import 'package:weslley_brito/helpers/di.dart';
import 'package:weslley_brito/helpers/ui_helpers.dart';
import 'user_chat_widget.dart';
import 'other_user_widget.dart';
import 'voice_preview_widget.dart';
import 'chat_bottom_bar_widget.dart';

class MainChatWidget extends StatefulWidget {
  final bool? isClosed;
  final dynamic otherImage;
  final dynamic otherName;
  final String consultantId;

  const MainChatWidget({super.key, required this.consultantId, this.isClosed, this.otherImage, this.otherName});

  @override
  State<MainChatWidget> createState() => _MainChatWidgetState();
}

class _MainChatWidgetState extends State<MainChatWidget> {
  // Handlers
  final VideoImageHandler _videoImageHandler = VideoImageHandler();
  final VoiceRecordingHandler _voiceHandler = VoiceRecordingHandler();
  final DocumentFileHandler _documentHandler = DocumentFileHandler();
  late ChatManager _chatManager;
  // Controllers
  final TextEditingController _chatController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  // State streams
  final BehaviorSubject<File?> _pendingImage$ =
  BehaviorSubject<File?>.seeded(null);
  final BehaviorSubject<Map<String, dynamic>?> _pendingDocument$ =
  BehaviorSubject<Map<String, dynamic>?>.seeded(null);
  final BehaviorSubject<String?> _pendingVoicePath$ =
  BehaviorSubject<String?>.seeded(null);
  final BehaviorSubject<bool> _showVoicePreview$ =
  BehaviorSubject<bool>.seeded(false);

  // Video support
  final BehaviorSubject<File?> _pendingVideo$ =
  BehaviorSubject<File?>.seeded(null);
  final BehaviorSubject<String?> _pendingVideoName$ =
  BehaviorSubject<String?>.seeded(null);

  // Getters
  bool get hasPendingVoice => _pendingVoicePath$.value != null;
  bool get hasPendingImage => _pendingImage$.value != null;
  bool get hasPendingDocument => _pendingDocument$.value != null;
  bool get hasPendingVideo => _pendingVideo$.value != null;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();

    appData.write(kKeyConsultantId, widget.consultantId);

    print(
        "MainChatWidget initState - Image Stream Hash: ${_pendingImage$.hashCode}");

    _chatManager = ChatManager(consultantId: widget.consultantId);
    _initializeHandlers();
    _loadData();

    // Debug: Listen to stream changes
    _pendingImage$.listen((file) {
      print("STREAM LISTENER: Image updated -> ${file?.path ?? 'null'}");
    });
  }
// In _MainChatWidgetState class

  void _initializeHandlers() async {
    // Initialize voice handler
    await _voiceHandler.initialize();

    // Listen for recording state changes
    _voiceHandler.isRecordingStream.listen((isRecording) {
      print("Recording state: $isRecording");

      if (!isRecording && !_showVoicePreview$.value) {
        // Recording just stopped, check if we have a file
        final path = _voiceHandler.currentRecordPath;
        if (path != null) {
          print("Recording completed, showing preview for: $path");
          _pendingVoicePath$.add(path);
          _showVoicePreview$.add(true);
          setState(() {});
        }
      }
    });

    // Listen for recording path changes
    _voiceHandler.currentRecordPathStream.listen((filePath) {
      print("Current record path updated: $filePath");
      if (filePath != null && !_voiceHandler.isRecording) {
        _pendingVoicePath$.add(filePath);
        _showVoicePreview$.add(true);
        setState(() {});
      }
    });

    // Listen for recording errors
    _voiceHandler.recordingErrorStream.listen((error) {
      if (error.isNotEmpty && mounted) {
        print("Recording error: $error");
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Recording error: $error")),
        );
      }
    });
  }

  void _toggleRecording() async {
    print("🎤 Toggle recording called");

    if (_voiceHandler.isRecording) {
      print("🛑 Stopping recording...");
      final filePath = await _voiceHandler.stopRecording();
      print("📁 Recording stopped, file path: $filePath");

      if (filePath != null && mounted) {
        // Verify file exists and has content
        final file = File(filePath);
        final exists = await file.exists();
        print("📁 File exists after stop: $exists");

        if (exists) {
          final stat = await file.stat();
          print("📊 File size: ${stat.size} bytes");

          if (stat.size > 1024) {
            // At least 1KB
            print("✅ File valid, showing preview");
            _pendingVoicePath$.add(filePath);
            _showVoicePreview$.add(true);
            setState(() {});
          } else {
            print("❌ File too small, not showing preview");
            _voiceHandler.deleteRecording(filePath);
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text("Recording too short")),
            );
          }
        } else {
          print("❌ File doesn't exist");
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("Recording file not found")),
          );
        }
      } else {
        print("❌ No file path returned");
      }
    } else {
      print("🎤 Starting recording...");
      // Clear other pending files but keep image if selected
      _clearOtherPendingFiles(excludeImage: true);

      final started = await _voiceHandler.startRecording();
      print("🎤 Recording started: $started");

      if (!started && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Failed to start recording")),
        );
      }
    }
  }

// Updated voice preview builder
  Widget _buildVoicePreview() {
    return StreamBuilder<bool>(
      stream: _showVoicePreview$,
      builder: (context, showSnapshot) {
        final shouldShow = showSnapshot.data ?? false;
        print("Voice preview should show: $shouldShow");

        if (!shouldShow) return SizedBox.shrink();

        return StreamBuilder<String?>(
          stream: _pendingVoicePath$,
          builder: (context, pathSnapshot) {
            final path = pathSnapshot.data;
            print("Voice preview path: $path");

            if (path == null) return SizedBox.shrink();

            return VoicePreviewWidget(
              filePath: path,
              onCancel: _deleteVoiceMessage,
            );
          },
        );
      },
    );
  }

// Update the _buildAllPreviews method
  Widget _buildAllPreviews() {
    print("Building all previews - "
        "Image: ${hasPendingImage}, "
        "Video: ${hasPendingVideo}, "
        "Doc: ${hasPendingDocument}, "
        "Voice: ${hasPendingVoice}");

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildImagePreview(),
        _buildVideoPreview(),
        _buildDocumentPreview(),
        _buildVoicePreview(), // Use the new method
      ],
    );
  }

// Updated delete voice message
  void _deleteVoiceMessage() {
    final path = _pendingVoicePath$.value;
    print("Deleting voice message: $path");

    if (path != null) {
      _voiceHandler.deleteRecording(path);
    }

    _pendingVoicePath$.add(null);
    _showVoicePreview$.add(false);
    setState(() {});
  }

  void _loadData() {
    _chatManager.loadInitialMessages();
    _chatManager.initializePusher();
  }

  @override
  void dispose() {
    _chatController.dispose();
    _scrollController.dispose();

    _pendingImage$.close();
    _pendingDocument$.close();
    _pendingVoicePath$.close();
    _showVoicePreview$.close();
    _pendingVideo$.close();
    _pendingVideoName$.close();

    _voiceHandler.dispose();
    _chatManager.dispose();
    super.dispose();
  }

  // Attachment Modal
  void _onAttach() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (ctx) {
        return Container(
          margin: EdgeInsets.all(16.w),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20.r),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: EdgeInsets.all(16.w),
                decoration: BoxDecoration(
                  border:
                  Border(bottom: BorderSide(color: Colors.grey.shade200)),
                ),
                child: Row(
                  children: [
                    Icon(Icons.attach_file, color: Colors.blue, size: 24.sp),
                    SizedBox(width: 12.w),
                    Text("Attach File",
                        style: TextStyle(
                            fontSize: 18.sp, fontWeight: FontWeight.w600)),
                  ],
                ),
              ),
              ListTile(
                leading: Icon(Icons.image, color: Colors.blue),
                title: Text("Image"),
                subtitle: Text("Send photo or image"),
                onTap: () {
                  Navigator.pop(context);
                  _pickImage();
                },
              ),
              ListTile(
                leading: Icon(Icons.videocam, color: Colors.purple),
                title: Text("Video"),
                subtitle: Text("Send video file"),
                onTap: () {
                  Navigator.pop(context);
                  _pickVideo();
                },
              ),
              ListTile(
                leading: Icon(Icons.description, color: Colors.orange),
                title: Text("Document"),
                subtitle: Text("PDF, Word, Text files"),
                onTap: () {
                  Navigator.pop(context);
                  _pickDocument();
                },
              ),
              StreamBuilder<bool>(
                stream: _voiceHandler.isRecordingStream,
                builder: (context, snapshot) {
                  final isRecording = snapshot.data ?? false;
                  return ListTile(
                    leading: Icon(
                      isRecording ? Icons.stop : Icons.mic,
                      color: isRecording ? Colors.red : Colors.purple,
                    ),
                    title:
                    Text(isRecording ? "Stop Recording" : "Record Voice"),
                    subtitle: Text(
                        isRecording ? "Stop and send" : "Record voice message"),
                    onTap: () {
                      Navigator.pop(context);
                      _toggleRecording();
                    },
                  );
                },
              ),
              Container(
                margin: EdgeInsets.all(16.w),
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey.shade100,
                    foregroundColor: Colors.grey.shade700,
                  ),
                  child: Text("Cancel"),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  // Pick Image
  void _pickImage() async {
    if (!mounted) return;

    _videoImageHandler.showImageSourceDialog(
      context,
      onImageSelected: (File imageFile) {
        if (!mounted) return;

        print("IMAGE SELECTED: ${imageFile.path}");
        print("FILE EXISTS: ${imageFile.existsSync()}");

        // Clear other files, but keep image
        _clearOtherPendingFiles(excludeImage: true);

        _pendingImage$.add(imageFile);
        print("STREAM UPDATED: ${_pendingImage$.value?.path}");

        _chatController.clear();
        setState(() {}); // Force rebuild
      },
    );
  }

  // Pick Video
  void _pickVideo() async {
    if (!mounted) return;

    try {
      final picker = ImagePicker();
      final XFile? video = await picker.pickVideo(
        source: ImageSource.gallery,
        maxDuration: const Duration(minutes: 5),
      );

      if (!mounted) return;

      if (video != null) {
        final file = File(video.path);
        final fileSize = await file.length();

        if (fileSize > 50 * 1024 * 1024) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
                content: Text("Video too large. Max 50 MB allowed.")),
          );
          return;
        }

        _clearOtherPendingFiles(excludeImage: true); // Keep image if selected
        _pendingVideo$.add(file);
        _pendingVideoName$.add(video.name.split('/').last);
        _chatController.clear();
        setState(() {});
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Failed to select video")),
      );
    }
  }

  // Pick Document
  void _pickDocument() async {
    final document = await _documentHandler.pickDocument();
    if (document != null && mounted) {
      _clearOtherPendingFiles(excludeImage: true);
      _pendingDocument$.add(document);
      _chatController.clear();
      setState(() {});
    }
  }

  // Smart Clear: Exclude image if needed
  void _clearOtherPendingFiles({bool excludeImage = false}) {
    if (!excludeImage && _pendingImage$.value != null) {
      _pendingImage$.add(null);
    }
    if (_pendingVideo$.value != null) {
      _pendingVideo$.add(null);
      _pendingVideoName$.add(null);
    }
    if (_pendingDocument$.value != null) {
      _pendingDocument$.add(null);
    }
    if (_pendingVoicePath$.value != null) {
      _pendingVoicePath$.add(null);
      _showVoicePreview$.add(false);
    }
  }


  void _sendMessage() async {
    print("Send message called, isLoading: $_isLoading");
    if (_isLoading) return;

    setState(() {
      _isLoading = true;
    });
    print("Loading started");

    try {
      bool success = false;

      if (hasPendingVoice) {
        _sendVoiceMessage();
      } else if (hasPendingImage) {
        _sendImageMessage();
      } else if (hasPendingVideo) {
        _sendVideoMessage();
      } else if (hasPendingDocument) {
        _sendDocumentMessage();
      } else if (_chatController.text.trim().isNotEmpty) {
        _sendTextMessage();
      } else {
        // No content to send
        setState(() {
          _isLoading = false;
        });
        return;
      }

      print("Send completed with success: $success");

      // Only clear loading if message was actually sent
      if (success) {
        setState(() {
          _isLoading = false;
        });
      } else {
        // If failed, keep loading for a bit then stop
        await Future.delayed(Duration(seconds: 1));
        if (mounted) {
          setState(() {
            _isLoading = false;
          });
        }
      }

    } catch (e) {
      print("Send message error: $e");
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }




  Future<bool> _sendTextMessage() async {
    final text = _chatController.text.trim();
    if (text.isNotEmpty) {
      final success = await _chatManager.sendTextMessage(text);
      if (success) _chatController.clear();
      return success;
    }
    return false;
  }

  Future<bool> _sendImageMessage() async {
    final file = _pendingImage$.value;
    if (file != null) {
      final success = await _chatManager.sendFileMessage(file);
      if (success) {
        _pendingImage$.add(null);
        setState(() {});
      }
      return success;
    }
    return false;
  }

  Future<bool> _sendVideoMessage() async {
    final file = _pendingVideo$.value;
    if (file != null) {
      final success = await _chatManager.sendFileMessage(file);
      if (success) {
        _pendingVideo$.add(null);
        _pendingVideoName$.add(null);
        setState(() {});
      }
      return success;
    }
    return false;
  }

  Future<bool> _sendDocumentMessage() async {
    final doc = _pendingDocument$.value;
    if (doc != null) {
      final success = await _chatManager.sendFileMessage(doc['file']);
      if (success) {
        _pendingDocument$.add(null);
        setState(() {});
      }
      return success;
    }
    return false;
  }


  Future<bool> _sendVoiceMessage() async {
    final path = _pendingVoicePath$.value;
    print("Sending voice message: $path");

    if (path != null) {
      final file = File(path);

      // Verify file exists and has content
      if (await file.exists()) {
        final stat = await file.stat();
        if (stat.size > 1024) {
          // At least 1KB
          final success = await _chatManager.sendFileMessage(file);
          if (success) {
            print("Voice message sent successfully");
            _pendingVoicePath$.add(null);
            _showVoicePreview$.add(false);
            _voiceHandler.reset();
            setState(() {});
            return true;
          } else if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text("Failed to send voice message")),
            );
            return false;
          }
        } else {
          print("Recording too short, not sending");
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text("Recording too short")),
            );
          }
          _deleteVoiceMessage();
          return false;
        }
      } else {
        print("Recording file not found");
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("Recording file not found")),
          );
        }
        _deleteVoiceMessage();
        return false;
      }
    }
    return false;
  }



  // Image Preview
  Widget _buildImagePreview() {
    print(
        "REBUILDING IMAGE PREVIEW - Value: ${_pendingImage$.value?.path ?? 'null'}");

    return StreamBuilder<File?>(
      stream: _pendingImage$,
      builder: (context, snapshot) {
        print(
            "STREAMBUILDER: ${snapshot.connectionState} | Data: ${snapshot.data?.path ?? 'null'}");

        final file = snapshot.data;
        if (file == null || !file.existsSync()) {
          return SizedBox.shrink();
        }

        return Container(
          decoration: BoxDecoration(
              color: Colors.transparent
          ),
          margin: EdgeInsets.only(bottom: 8.h, left: 8.w),
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12.r),
                child: Image.file(
                  file,
                  width: 80.w,
                  height: 80.h,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(
                    width: 120.w,
                    height: 120.h,
                    color: Colors.red.shade100,
                    child: Icon(Icons.broken_image, color: Colors.red),
                  ),
                ),
              ),
              Positioned(
                top: -8.h,
                right: -8.w,
                child: GestureDetector(
                  onTap: () {
                    _pendingImage$.add(null);
                    setState(() {});
                  },
                  child: Container(
                    width: 24.w,
                    height: 24.h,
                    decoration: BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 2),
                    ),
                    child: Icon(Icons.close, color: Colors.white, size: 14.sp),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  // Other previews (video, document, voice) - same as before
  Widget _buildVideoPreview() {
    return StreamBuilder<File?>(
      stream: _pendingVideo$,
      builder: (context, snapshot) {
        final file = snapshot.data;
        if (file == null) return SizedBox.shrink();

        return StreamBuilder<String?>(
          stream: _pendingVideoName$,
          builder: (context, nameSnap) {
            return _buildPreviewContainer(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.videocam, color: Colors.purple, size: 40.sp),
                  SizedBox(height: 8.h),
                  Text(
                    nameSnap.data ?? "Video",
                    style: TextStyle(
                        color: Colors.purple.shade800, fontSize: 10.sp),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
              label: "VIDEO",
              color: Colors.purple.shade300,
              onClose: () {
                _pendingVideo$.add(null);
                _pendingVideoName$.add(null);
                setState(() {});
              },
            );
          },
        );
      },
    );
  }

  Widget _buildDocumentPreview() {
    return StreamBuilder<Map<String, dynamic>?>(
      stream: _pendingDocument$,
      builder: (context, snapshot) {
        final doc = snapshot.data;
        if (doc == null) return SizedBox.shrink();

        return _buildPreviewContainer(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(_documentHandler.getDocumentIcon(doc['type']),
                  color: Colors.white, size: 40.sp),
              SizedBox(height: 8.h),
              Text(
                doc['name'],
                style: TextStyle(color: Colors.white, fontSize: 10.sp),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
              ),
            ],
          ),
          label: "DOCUMENT",
          color: Colors.orange.shade300,
          onClose: () {
            _pendingDocument$.add(null);
            setState(() {});
          },
          backgroundColor: _documentHandler.getDocumentColor(doc['type']),
        );
      },
    );
  }

  Widget _buildPreviewContainer({
    required Widget child,
    required String label,
    required Color color,
    required VoidCallback onClose,
    Color? backgroundColor,
  }) {
    return Container(
      decoration: BoxDecoration(
          color: Colors.transparent
      ),
      margin: EdgeInsets.only(bottom: 8.h, left: 8.w),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            width: 80.w,
            height: 80.h,
            decoration: BoxDecoration(
              color: backgroundColor ?? color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12.r),
              border: Border.all(color: color, width: 2),
            ),
            child: child,
          ),
          Positioned(
            top: -8.h,
            right: -8.w,
            child: GestureDetector(
              onTap: onClose,
              child: Container(
                width: 24.w,
                height: 24.h,
                decoration: BoxDecoration(
                  color: Colors.red,
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 2.w),
                ),
                child: Icon(Icons.close, color: Colors.white, size: 14.sp),
              ),
            ),
          ),
          Positioned(
            bottom: 4.h,
            left: 8.w,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
              decoration: BoxDecoration(
                color: Colors.black54,
                borderRadius: BorderRadius.circular(8.r),
              ),
              child: Text(
                label,
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 10.sp,
                    fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRecordingUI() {
    return StreamBuilder<bool>(
      stream: _voiceHandler.isRecordingStream,
      builder: (context, snapshot) {
        if (!(snapshot.data ?? false)) return SizedBox.shrink();

        return Container(
          padding: EdgeInsets.all(16.w),
          margin: EdgeInsets.symmetric(vertical: 8.h),
          decoration: BoxDecoration(
            gradient: LinearGradient(
                colors: [Colors.purple.shade50, Colors.blue.shade50]),
            borderRadius: BorderRadius.circular(16.r),
            border: Border.all(color: Colors.purple.shade100),
          ),
          child: Row(
            children: [
              Icon(Icons.mic, color: Colors.purple, size: 24.sp),
              SizedBox(width: 12.w),
              Expanded(
                child: StreamBuilder<Duration>(
                  stream: _voiceHandler.recordDurationStream,
                  builder: (context, snap) {
                    final d = snap.data ?? Duration.zero;
                    final m =
                    d.inMinutes.remainder(60).toString().padLeft(2, '0');
                    final s =
                    d.inSeconds.remainder(60).toString().padLeft(2, '0');
                    return Text('Recording: $m:$s',
                        style: TextStyle(
                            fontSize: 16.sp,
                            fontWeight: FontWeight.bold,
                            color: Colors.purple.shade800));
                  },
                ),
              ),
              IconButton(
                  onPressed: _voiceHandler.stopRecording,
                  icon: Icon(Icons.stop, color: Colors.red, size: 24.sp)),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: Column(
          children: [
            _buildRecordingUI(),
            Expanded(
              child: StreamBuilder<List<DoctorChatModel>>(
                stream: _chatManager.messagesStream,
                builder: (context, snapshot) {
                  if (snapshot.hasData && snapshot.data!.isNotEmpty) {
                    return ListView.builder(
                      controller: _scrollController,
                      reverse: true,
                      itemCount: snapshot.data!.length,
                      itemBuilder: (context, index) {
                        final msg = snapshot.data![index];
                        final isMe = msg.sender?.id.toString() ==
                            appData.read(kKeyUserID).toString();
                        return isMe
                            ? UserChatWidget(message: msg)
                            : OtherUserChatWidget(message: msg);
                      },
                    );
                  } else if (snapshot.hasError) {
                    return Center(child: Text('Error loading messages'));
                  } else if (snapshot.connectionState == ConnectionState.waiting) {
                    return Center(child: CircularProgressIndicator());
                  } else if (snapshot.data ==[] || snapshot.data == null|| snapshot.data!.isEmpty ) {
                    return Center(child: Text('NO data available'));
                  } else {
                    return Center(child: Text('Error loading messages'));
                  }
                },
              ),
            ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                _buildAllPreviews(),
              ],
            ),
            widget.isClosed == true && widget.isClosed !=null? SizedBox(
              child: Column(
                children: [
                  Text("The consultation is closed",style: TextStyle(fontWeight: FontWeight.w500),),
                  SizedBox(height: 20.h,),
                  Text("How was the service? provide a review??",style: TextStyle(fontWeight: FontWeight.w400),),
                  SizedBox(height: 16.h,),
                  GestureDetector(
                    onTap: () {
                      showModalBottomSheet(
                        context: context,
                        isScrollControlled: true,
                        backgroundColor: Colors.transparent,
                        builder: (_) {
                          return SubmitReview(
                            consultantId: widget.consultantId.toString(),
                            name: widget.otherName.toString(),
                            image: widget.otherImage,
                          );
                        },
                      );
                    },
                    child: Container(
                      height: 50.h,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: Colors.transparent,
                        borderRadius: BorderRadius.circular(4.r),
                        border: Border.all(color: Colors.deepPurpleAccent),
                      ),
                      child: Center(
                        child:Text("Rate and Review now",style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w500),),
                      ),
                    ),
                  ),
                  SizedBox(height: 16.h,),
                  Text("If any issue you can take support from admin",style: TextStyle(fontWeight: FontWeight.w400),),
                  SizedBox(height: 16.h,),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      minimumSize: const Size(double.infinity, 48),
                    ),
                    onPressed: () async {
                      final Uri url = Uri.parse("https://api.whatsapp.com/send/?phone=5511912724004&text&type=phone_number&app_absent=0");
                      if (await canLaunchUrl(url)) {
                        await launchUrl(url, mode: LaunchMode.externalApplication);
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Could not open WhatsApp')),
                        );
                      }
                    },
                    child: const Text(
                      "Support",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),

                ],
              ),
            ) :
            ChatBottomBarWidget(
              isLoading: _isLoading,
              chatController: _chatController,
              onTapAdd: _onAttach,
              onTapMic: _toggleRecording,
              onSendTap: _sendMessage,
              isRecording: _voiceHandler.isRecording,
              hasPendingVoice: hasPendingVoice,
              hasPendingImage: hasPendingImage,
              hasPendingVideo: hasPendingVideo,
              hasPendingDocument: hasPendingDocument,
            ),
            UIHelper.verticalSpace(8.h),
          ],
        ),
      ),
    );
  }
}