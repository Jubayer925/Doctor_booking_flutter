

//
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:get/get.dart';
// import 'package:url_launcher/url_launcher.dart';
// import 'package:weslley_brito/common_widgets/video_player.dart';
// import 'package:weslley_brito/features/doctor/doctor_chat/widget/user_chat_widget.dart' hide VideoPlayerScreen;
// import '../../../../helpers/ui_helpers.dart';
// import '../../../media_player/video_player.dart' hide VideoPlayerScreen;
// import '../model/GetChatModel.dart';
//
// class OtherUserChatWidget extends StatelessWidget {
//   final DoctorChatModel message;
//
//   const OtherUserChatWidget({super.key, required this.message});
//
//   bool get hasFile => message.file?.isNotEmpty == true;
//
//   bool get isImage {
//     if (!hasFile) return false;
//     final file = message.file!.toLowerCase();
//     return file.endsWith('.jpg') ||
//         file.endsWith('.jpeg') ||
//         file.endsWith('.png') ||
//         file.endsWith('.gif');
//   }
//
//   bool get isPdf {
//     if (!hasFile) return false;
//     return message.file!.toLowerCase().endsWith('.pdf');
//   }
//
//   bool get isDocument {
//     if (!hasFile) return false;
//     final file = message.file!.toLowerCase();
//     return file.endsWith('.doc') ||
//         file.endsWith('.docx') ||
//         file.endsWith('.txt');
//   }
//
//   bool get isVideo {
//     if (!hasFile) return false;
//     final file = message.file!.toLowerCase();
//     return file.endsWith('.mp4') ||
//         file.endsWith('.mov') ||
//         file.endsWith('.avi') ||
//         file.endsWith('.wmv') ||
//         file.endsWith('.flv') ||
//         file.endsWith('.webm') ||
//         message.fileType == 'video'; // Also check file_type from API
//   }
//
//   void _openFile(BuildContext context) async {
//     if (hasFile) {
//       final url = message.file!;
//       if (await canLaunchUrl(Uri.parse(url))) {
//         await launchUrl(Uri.parse(url));
//       } else {
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(content: Text('Cannot open file')),
//         );
//       }
//     }
//   }
//
//   void _showVideoPlayer(BuildContext context) {
//     Get.to(VideoPlayerScreen(url: message.file!, ));
//   }
//
//   void _showImagePreview(BuildContext context) {
//     if (hasFile && isImage) {
//       showDialog(
//         context: context,
//         builder: (context) => Dialog(
//           backgroundColor: Colors.transparent,
//           child: Stack(
//             children: [
//               InteractiveViewer(
//                 child: Image.network(
//                   message.file!,
//                   fit: BoxFit.contain,
//                   errorBuilder: (context, error, stackTrace) {
//                     return Container(
//                       padding: EdgeInsets.all(20),
//                       color: Colors.white,
//                       child: Column(
//                         mainAxisSize: MainAxisSize.min,
//                         children: [
//                           Icon(Icons.error, color: Colors.red, size: 40),
//                           SizedBox(height: 10),
//                           Text('Failed to load image'),
//                         ],
//                       ),
//                     );
//                   },
//                 ),
//               ),
//               Positioned(
//                 top: 10,
//                 right: 10,
//                 child: CircleAvatar(
//                   backgroundColor: Colors.black54,
//                   child: IconButton(
//                     icon: Icon(Icons.close, color: Colors.white),
//                     onPressed: () => Navigator.pop(context),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       );
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: double.infinity,
//       alignment: Alignment.centerLeft,
//       margin: EdgeInsets.only(bottom: 16.h),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.start,
//         crossAxisAlignment: CrossAxisAlignment.end,
//         children: [
//           UIHelper.horizontalSpace(8.w),
//           Flexible(
//             child: Container(
//               constraints: BoxConstraints(
//                 maxWidth: MediaQuery.of(context).size.width * 0.7,
//               ),
//               padding: EdgeInsets.all(16.w),
//               decoration: BoxDecoration(
//                 gradient: LinearGradient(
//                   colors: [
//                     Color(0xff932BFD),
//                     Color(0xffAB86FC),
//                   ],
//                 ),
//                 borderRadius: BorderRadius.only(
//                   topLeft: Radius.circular(20.r),
//                   topRight: Radius.circular(20.r),
//                   bottomRight: Radius.circular(20.r),
//                 ),
//               ),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   // Sender Name
//                   if (message.sender?.name != null)
//                     Text(
//                       message.sender!.name!,
//                       style: TextStyle(
//                         fontSize: 12.sp,
//                         fontWeight: FontWeight.bold,
//                         color: Colors.white,
//                       ),
//                     ),
//
//                   if (message.sender?.name != null) SizedBox(height: 4.h),
//
//                   // File Preview
//                   if (hasFile) ...[
//                     if (isImage)
//                       GestureDetector(
//                         onTap: () => _showImagePreview(context),
//                         child: Container(
//                           width: double.infinity,
//                           height: 200.h,
//                           decoration: BoxDecoration(
//                             borderRadius: BorderRadius.circular(12.r),
//                             color: Colors.grey.shade300,
//                           ),
//                           child: ClipRRect(
//                             borderRadius: BorderRadius.circular(12.r),
//                             child: Image.network(
//                               message.file!,
//                               fit: BoxFit.cover,
//                               loadingBuilder: (context, child, loadingProgress) {
//                                 if (loadingProgress == null) return child;
//                                 return Center(
//                                   child: CircularProgressIndicator(
//                                     value: loadingProgress.expectedTotalBytes != null
//                                         ? loadingProgress.cumulativeBytesLoaded /
//                                         loadingProgress.expectedTotalBytes!
//                                         : null,
//                                   ),
//                                 );
//                               },
//                               errorBuilder: (context, error, stackTrace) {
//                                 return Container(
//                                   color: Colors.grey.shade300,
//                                   child: Column(
//                                     mainAxisAlignment: MainAxisAlignment.center,
//                                     children: [
//                                       Icon(Icons.image, color: Colors.grey, size: 40),
//                                       SizedBox(height: 8),
//                                       Text('Failed to load image'),
//                                     ],
//                                   ),
//                                 );
//                               },
//                             ),
//                           ),
//                         ),
//                       )
//                     else if (isVideo)
//                       GestureDetector(
//                         onTap: () {
//                           _showVideoPlayer(context);
//                         },
//                         child: Container(
//                           width: double.infinity,
//                           height: 200.h,
//                           decoration: BoxDecoration(
//                             borderRadius: BorderRadius.circular(12.r),
//                             color: Colors.black.withOpacity(0.7),
//                           ),
//                           child: Stack(
//                             children: [
//                               // Video thumbnail with play icon
//                               ClipRRect(
//                                 borderRadius: BorderRadius.circular(12.r),
//                                 child: VideoThumbnailWidget(videoUrl: message.file!),
//                               ),
//                               // Play button overlay
//                               Positioned.fill(
//                                 child: Center(
//                                   child: Container(
//                                     width: 60.w,
//                                     height: 60.h,
//                                     decoration: BoxDecoration(
//                                       color: Colors.white.withOpacity(0.9),
//                                       shape: BoxShape.circle,
//                                     ),
//                                     child: Icon(
//                                       Icons.play_arrow,
//                                       color: Color(0xff932BFD),
//                                       size: 40.sp,
//                                     ),
//                                   ),
//                                 ),
//                               ),
//                               // Video duration badge
//                               Positioned(
//                                 bottom: 8.h,
//                                 right: 8.w,
//                                 child: Container(
//                                   padding: EdgeInsets.symmetric(
//                                     horizontal: 8.w,
//                                     vertical: 4.h,
//                                   ),
//                                   decoration: BoxDecoration(
//                                     color: Colors.black.withOpacity(0.7),
//                                     borderRadius: BorderRadius.circular(8.r),
//                                   ),
//                                   child: Text(
//                                     'VIDEO',
//                                     style: TextStyle(
//                                       color: Colors.white,
//                                       fontSize: 10.sp,
//                                       fontWeight: FontWeight.bold,
//                                     ),
//                                   ),
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                       )
//                     else
//                       GestureDetector(
//                         onTap: () => _openFile(context),
//                         child: Container(
//                           padding: EdgeInsets.all(12.w),
//                           decoration: BoxDecoration(
//                             color: _getDocumentColor(),
//                             borderRadius: BorderRadius.circular(12.r),
//                           ),
//                           child: Row(
//                             children: [
//                               Icon(
//                                 _getDocumentIcon(),
//                                 color: Colors.white,
//                                 size: 32.sp,
//                               ),
//                               SizedBox(width: 12.w),
//                               Expanded(
//                                 child: Column(
//                                   crossAxisAlignment: CrossAxisAlignment.start,
//                                   children: [
//                                     Text(
//                                       _getFileName(),
//                                       style: TextStyle(
//                                         color: Colors.white,
//                                         fontWeight: FontWeight.bold,
//                                         fontSize: 14.sp,
//                                       ),
//                                       maxLines: 1,
//                                       overflow: TextOverflow.ellipsis,
//                                     ),
//                                     SizedBox(height: 4.h),
//                                     Text(
//                                       'Tap to open',
//                                       style: TextStyle(
//                                         color: Colors.white70,
//                                         fontSize: 12.sp,
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                       ),
//                     if (hasFile && message.content?.isNotEmpty == true)
//                       SizedBox(height: 12.h),
//                   ],
//
//                   // Text Content
//                   if (message.content?.isNotEmpty == true)
//                     Text(
//                       message.content!,
//                       style: TextStyle(
//                         fontSize: 14.sp,
//                         color: Colors.white,
//                       ),
//                     ),
//
//                   // Timestamp
//                   SizedBox(height: 8.h),
//                   Text(
//                     _formatTime(message.createdAt.toString()),
//                     style: TextStyle(
//                       fontSize: 10.sp,
//                       color: Colors.white,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Color _getDocumentColor() {
//     if (isPdf) return Colors.grey.withAlpha(150);
//     if (isDocument) return Colors.grey.withAlpha(150);
//     if (isVideo) return Colors.grey.withAlpha(150);
//     return Colors.grey.shade400;
//   }
//
//   IconData _getDocumentIcon() {
//     if (isPdf) return Icons.picture_as_pdf;
//     if (isDocument) return Icons.description;
//     if (isVideo) return Icons.videocam;
//     return Icons.insert_drive_file;
//   }
//
//   String _getFileName() {
//     if (!hasFile) return 'File';
//     final uri = Uri.parse(message.file!);
//     final pathSegments = uri.pathSegments;
//     return pathSegments.isNotEmpty ? pathSegments.last : 'Document';
//   }
//
//   String _formatTime(String? dateTime) {
//     if (dateTime == null) return '';
//     try {
//       final dt = DateTime.parse(dateTime);
//       return '${dt.hour.toString().padLeft(2, '0')}:${dt.minute.toString().padLeft(2, '0')}';
//     } catch (e) {
//       return '';
//     }
//   }
// }






import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:weslley_brito/features/media_player/image_priview.dart';
import 'package:weslley_brito/features/media_player/voice_player.dart';
import '../../../../helpers/ui_helpers.dart';
import '../../../media_player/video_player.dart';
import '../model/GetChatModel.dart';

class OtherUserChatWidget extends StatelessWidget {
  final DoctorChatModel message;

  const OtherUserChatWidget({super.key, required this.message});

  bool get hasFile => message.file?.isNotEmpty == true;

  bool get isImage {
    if (!hasFile) return false;
    final file = message.file!.toLowerCase();
    return file.endsWith('.jpg') ||
        file.endsWith('.jpeg') ||
        file.endsWith('.png') ||
        file.endsWith('.gif');
  }

  bool get isPdf {
    if (!hasFile) return false;
    return message.file!.toLowerCase().endsWith('.pdf');
  }

  bool get isDocument {
    if (!hasFile) return false;
    final file = message.file!.toLowerCase();
    return file.endsWith('.doc') ||
        file.endsWith('.docx') ||
        file.endsWith('.txt');
  }

  bool get isVideo {
    if (!hasFile) return false;
    final file = message.file!.toLowerCase();
    return file.endsWith('.mp4') ||
        file.endsWith('.mov') ||
        file.endsWith('.avi') ||
        file.endsWith('.wmv') ||
        file.endsWith('.flv') ||
        file.endsWith('.webm') ||
        message.fileType == 'video'; // Also check file_type from API
  }

  // Add audio file detection
  bool get isAudio {
    if (!hasFile) return false;
    final file = message.file!.toLowerCase();
    return file.endsWith('.mp3') ||
        file.endsWith('.wav') ||
        file.endsWith('.m4a') ||
        file.endsWith('.aac') ||
        file.endsWith('.ogg') ||
        message.fileType == 'audio'; // Also check file_type from API
  }

  void _openFile(BuildContext context) async {
    if (hasFile) {
      final url = message.file!;
      if (await canLaunchUrl(Uri.parse(url))) {
        await launchUrl(Uri.parse(url));
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Cannot open file')),
        );
      }
    }
  }

  void _showVideoPlayer(BuildContext context) {
    Get.to(VideoPlayerScreen(videoUrl: message.file!));
  }

  void _showImagePreview(BuildContext context) {
    if (hasFile && isImage) {
      Get.to(ImagePreviewScreen(
        imageUrl: message.file!,
        fileName: _getFileName(),
      ));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      alignment: Alignment.centerLeft,
      margin: EdgeInsets.only(bottom: 16.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          UIHelper.horizontalSpace(8.w),
          Flexible(
            child: Container(
              constraints: BoxConstraints(
                maxWidth: MediaQuery.of(context).size.width * 0.7,
              ),
              padding: EdgeInsets.all(16.w),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Color(0xff932BFD),
                    Color(0xffAB86FC),
                  ],
                ),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(20.r),
                  topRight: Radius.circular(20.r),
                  bottomRight: Radius.circular(20.r),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Sender Name
                  if (message.sender?.name != null)
                    Text(
                      message.sender!.name!,
                      style: TextStyle(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),

                  if (message.sender?.name != null) SizedBox(height: 4.h),

                  // File Preview
                  if (hasFile) ...[
                    if (isImage)
                      GestureDetector(
                        onTap: () => _showImagePreview(context),
                        child: Container(
                          width: double.infinity,
                          height: 200.h,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12.r),
                            color: Colors.white,
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(12.r),
                            child: Image.network(
                              message.file!,
                              fit: BoxFit.cover,
                              loadingBuilder: (context, child, loadingProgress) {
                                if (loadingProgress == null) return child;
                                return Center(
                                  child: CircularProgressIndicator(
                                    value: loadingProgress.expectedTotalBytes != null
                                        ? loadingProgress.cumulativeBytesLoaded /
                                        loadingProgress.expectedTotalBytes!
                                        : null,
                                  ),
                                );
                              },
                              errorBuilder: (context, error, stackTrace) {
                                return Container(
                                  color: Colors.grey.shade200,
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(Icons.image, color: Colors.grey, size: 40),
                                      SizedBox(height: 8),
                                      Text('Failed to load image'),
                                    ],
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
                      )
                    else if (isVideo)
                      GestureDetector(
                        onTap: (){
                          _showVideoPlayer(context);
                        },
                        child: Container(
                          width: double.infinity,
                          height: 200.h,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12.r),
                            color: Colors.black.withOpacity(0.7),
                          ),
                          child: Stack(
                            children: [
                              // Video thumbnail with play icon
                              ClipRRect(
                                borderRadius: BorderRadius.circular(12.r),
                                child: VideoThumbnailWidget(videoUrl: message.file!),
                              ),
                              // Play button overlay
                              Positioned.fill(
                                child: Center(
                                  child: Container(
                                    width: 60.w,
                                    height: 60.h,
                                    decoration: BoxDecoration(
                                      color: Colors.white.withOpacity(0.9),
                                      shape: BoxShape.circle,
                                    ),
                                    child: Icon(
                                      Icons.play_arrow,
                                      color: Color(0xff932BFD),
                                      size: 40.sp,
                                    ),
                                  ),
                                ),
                              ),
                              // Video duration badge
                              Positioned(
                                bottom: 8.h,
                                right: 8.w,
                                child: Container(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 8.w,
                                    vertical: 4.h,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.black.withOpacity(0.7),
                                    borderRadius: BorderRadius.circular(8.r),
                                  ),
                                  child: Text(
                                    'VIDEO',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 10.sp,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      )
                    else if (isAudio)
                      // Audio Player Widget
                        VoiceMessagePlayer(
                          audioUrl: message.file!,
                          fileName: _getFileName(),
                        )
                      else
                        GestureDetector(
                          onTap: () => _openFile(context),
                          child: Container(
                            padding: EdgeInsets.all(12.w),
                            decoration: BoxDecoration(
                              color: _getDocumentColor(),
                              borderRadius: BorderRadius.circular(12.r),
                            ),
                            child: Row(
                              children: [
                                Icon(
                                  _getDocumentIcon(),
                                  color: Colors.white,
                                  size: 32.sp,
                                ),
                                SizedBox(width: 12.w),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        _getFileName(),
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 14.sp,
                                        ),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                      SizedBox(height: 4.h),
                                      Text(
                                        'Tap to open',
                                        style: TextStyle(
                                          color: Colors.white70,
                                          fontSize: 12.sp,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                    if (hasFile && message.content?.isNotEmpty == true)
                      SizedBox(height: 12.h),
                  ],

                  // Text Content
                  if (message.content?.isNotEmpty == true)
                    Text(
                      message.content!,
                      style: TextStyle(
                        fontSize: 14.sp,
                        color: Colors.white,
                      ),
                    ),

                  // Timestamp
                  SizedBox(height: 8.h),
                  Text(
                    _formatTime(message.createdAt.toString()),
                    style: TextStyle(
                      fontSize: 10.sp,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Color _getDocumentColor() {
    if (isPdf) return Colors.purple;
    if (isDocument) return Colors.blue;
    if (isVideo) return Colors.purple;
    if (isAudio) return Colors.green; // Audio color
    return Colors.grey.shade400;
  }

  IconData _getDocumentIcon() {
    if (isPdf) return Icons.picture_as_pdf;
    if (isDocument) return Icons.description;
    if (isVideo) return Icons.videocam;
    if (isAudio) return Icons.audiotrack; // Audio icon
    return Icons.insert_drive_file;
  }

  String _getFileName() {
    if (!hasFile) return 'File';
    final uri = Uri.parse(message.file!);
    final pathSegments = uri.pathSegments;
    return pathSegments.isNotEmpty ? pathSegments.last : 'Document';
  }

  String _formatTime(String? dateTime) {
    if (dateTime == null) return '';
    try {
      final dt = DateTime.parse(dateTime);
      return '${dt.hour.toString().padLeft(2, '0')}:${dt.minute.toString().padLeft(2, '0')}';
    } catch (e) {
      return '';
    }
  }
}