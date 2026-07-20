//
// import 'dart:math' as math;
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import '../../../../helpers/ui_helpers.dart';
//
// // Updated ChatBottomBarWidget with video and document support
// class ChatBottomBarWidget extends StatefulWidget {
//   final Function() onTapAdd, onTapMic, onSendTap;
//   final TextEditingController chatController;
//   final bool isRecording;
//   final bool hasPendingVoice;
//   final bool hasPendingImage;
//   final bool hasPendingVideo; // New parameter for videos
//   final bool hasPendingDocument;
//   final bool isLoading; // Add this
//
//   const ChatBottomBarWidget({
//     super.key,
//     required this.onTapMic,
//     required this.onTapAdd,
//     required this.onSendTap,
//     required this.chatController,
//     required this.isRecording,
//     required this.hasPendingVoice,
//     required this.hasPendingImage,
//     required this.hasPendingVideo, // Add this new parameter
//     required this.hasPendingDocument, required this.isLoading,
//   });
//
//   @override
//   State<ChatBottomBarWidget> createState() => _ChatBottomBarWidgetState();
// }
//
// class _ChatBottomBarWidgetState extends State<ChatBottomBarWidget> {
//
//
//   @override
//   void initState() {
//
//
//     print(">>>>>>>>>>>>>>>>>>>> loading value ${widget.isLoading}");
//
//
//     super.initState();
//   }
//
//
//   @override
//   Widget build(BuildContext context) {
//     final hasContent = widget.chatController.text.isNotEmpty ||
//         widget.hasPendingVoice ||
//         widget.hasPendingImage ||
//         widget.hasPendingVideo || // Include video in content check
//         widget.hasPendingDocument;
//
//     return SizedBox(
//       height: 50.h,
//       width: double.infinity,
//       child: Row(
//         children: [
//           Flexible(
//             child: Container(
//               height: 56.h,
//               padding: EdgeInsets.symmetric(vertical: 4.h),
//               decoration: BoxDecoration(
//                 color: Colors.black,
//                 borderRadius: BorderRadius.circular(50.0.r),
//               ),
//               child: Row(
//                 children: [
//                   // Add Button
//                   IconButton(
//                     onPressed: widget.onTapAdd,
//                     icon: Icon(
//                       Icons.add,
//                       color: Colors.white,
//                       size: 22.sp,
//                     ),
//                   ),
//
//                   // Text Field
//                   Expanded(
//                     child: TextField(
//                       cursorColor: Colors.white,
//                       controller: widget.chatController,
//                       style: TextStyle(
//                         color: Colors.white,
//                         fontSize: 14.sp,
//                       ),
//                       decoration: InputDecoration(
//                         hintText: _getHintText(),
//                         hintStyle: TextStyle(
//                           color: Colors.white54,
//                           fontSize: 14.sp,
//                         ),
//                         border: InputBorder.none,
//                         contentPadding: EdgeInsets.symmetric(horizontal: 8.w),
//                       ),
//                     ),
//                   ),
//
//                   // Mic Button - Only show when no content
//                   if (!hasContent)
//                     IconButton(
//                       onPressed: widget.onTapMic,
//                       icon: Icon(
//                         widget.isRecording ? Icons.stop : Icons.mic,
//                         color: widget.isRecording ? Colors.red : Colors.white,
//                         size: 22.sp,
//                       ),
//                     ),
//                 ],
//               ),
//             ),
//           ),
//
//           UIHelper.horizontalSpace(12.h),
//
//           // Single Send Button for text, voice, image, video and document
//           // Single Send Button for text, voice, image, video and document
//           GestureDetector(
//             onTap: widget.isLoading ? null : widget.onSendTap, // Disable when loading
//             child: Container(
//               padding: EdgeInsets.all(12.w),
//               decoration: BoxDecoration(
//                 color: hasContent && !widget.isLoading ? Colors.blue : Colors.grey,
//                 shape: BoxShape.circle,
//               ),
//               child: widget.isLoading
//                   ? SizedBox(
//                 width: 20.w,
//                 height: 20.h,
//                 child: CircularProgressIndicator(
//                 color: Colors.purple,
//                 ),
//               )
//                   : Icon(
//                 Icons.send,
//                 color: Colors.white,
//                 size: 24.sp,
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   String _getHintText() {
//     if (widget.hasPendingVoice) return "Voice recorded - Tap send";
//     if (widget.hasPendingImage) return "Image selected - Tap send";
//     if (widget.hasPendingVideo) return "Video selected - Tap send"; // New hint for videos
//     if (widget.hasPendingDocument) return "Document selected - Tap send";
//     return "Type a message...";
//   }
// }


import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:weslley_brito/features/media_player/loading_animation.dart';
import '../../../../helpers/ui_helpers.dart';

class ChatBottomBarWidget extends StatelessWidget {
  final Function() onTapAdd, onTapMic, onSendTap;
  final TextEditingController chatController;
  final bool isRecording;
  final bool hasPendingVoice;
  final bool hasPendingImage;
  final bool hasPendingVideo;
  final bool hasPendingDocument;
  final bool isLoading; // Add this

  const ChatBottomBarWidget({
    super.key,
    required this.onTapMic,
    required this.onTapAdd,
    required this.onSendTap,
    required this.chatController,
    required this.isRecording,
    required this.hasPendingVoice,
    required this.hasPendingImage,
    required this.hasPendingVideo,
    required this.hasPendingDocument,
    required this.isLoading, // Add this
  });

  @override
  Widget build(BuildContext context) {
    final hasContent = chatController.text.isNotEmpty ||
        hasPendingVoice ||
        hasPendingImage ||
        hasPendingVideo ||
        hasPendingDocument;

    return SizedBox(
      height: 50.h,
      width: double.infinity,
      child: Row(
        children: [
          Flexible(
            child: Container(
              height: 56.h,
              padding: EdgeInsets.symmetric(vertical: 4.h),
              decoration: BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.circular(50.0.r),
              ),
              child: Row(
                children: [
                  // Add Button
                  IconButton(
                    onPressed: onTapAdd,
                    icon: Icon(
                      Icons.add,
                      color: Colors.white,
                      size: 22.sp,
                    ),
                  ),

                  // Text Field
                  Expanded(
                    child: TextField(
                      cursorColor: Colors.white,
                      controller: chatController,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 14.sp,
                      ),
                      decoration: InputDecoration(
                        hintText: _getHintText(),
                        hintStyle: TextStyle(
                          color: Colors.white54,
                          fontSize: 14.sp,
                        ),
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.symmetric(horizontal: 8.w),
                      ),
                    ),
                  ),

                  // Mic Button - Only show when no content
                  if (!hasContent && !isLoading) // Hide mic when loading
                    IconButton(
                      onPressed: onTapMic,
                      icon: Icon(
                        isRecording ? Icons.stop : Icons.mic,
                        color: isRecording ? Colors.red : Colors.white,
                        size: 22.sp,
                      ),
                    ),
                ],
              ),
            ),
          ),

          UIHelper.horizontalSpace(12.h),

          // Single Send Button for text, voice, image, video and document
          GestureDetector(
            onTap: isLoading ? null : onSendTap, // Disable when loading
            child: Container(
              padding: EdgeInsets.all(12.w),
              decoration: BoxDecoration(
                color: hasContent && !isLoading ? Colors.blue : Colors.grey,
                shape: BoxShape.circle,
              ),
              child: isLoading
                  ? SizedBox(
                width: 20.w,
                height: 20.h,


                child: EqualizerLoading(),
              )
                  : Icon(
                Icons.send,
                color: Colors.white,
                size: 24.sp,
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _getHintText() {
    if (isLoading) return "Sending...";
    if (hasPendingVoice) return "Voice recorded - Tap send";
    if (hasPendingImage) return "Image selected - Tap send";
    if (hasPendingVideo) return "Video selected - Tap send";
    if (hasPendingDocument) return "Document selected - Tap send";
    return "Type a message...";
  }
}