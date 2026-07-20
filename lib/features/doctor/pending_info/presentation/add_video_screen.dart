import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'package:video_thumbnail/video_thumbnail.dart';
import 'package:path_provider/path_provider.dart';
import 'package:video_player/video_player.dart';
import 'package:weslley_brito/assets_helper/app_colors.dart';
import 'package:weslley_brito/assets_helper/app_fonts.dart';
import 'package:weslley_brito/assets_helper/app_image.dart';
import 'package:weslley_brito/helpers/ui_helpers.dart';
import '../../../../common_widgets/auth_button.dart';
import '../../../../helpers/all_routes.dart';
import '../../../../helpers/navigation_service.dart';
import '../../../../helpers/toast.dart';
import '../../../../networks/api_acess.dart';

class AddVideoScreen extends StatefulWidget {

  final dynamic bankCpf;
  final dynamic bankType;
  final dynamic bankName;
  final dynamic bankAccountNumber;
  final dynamic bankAccountDv;
  final dynamic currentAccount;
  final dynamic currentDv;
  final dynamic specializations;
  final dynamic uf;
  final dynamic crm;
  final dynamic zip;
  final dynamic address;
  final dynamic houseNumber;
  final dynamic road;
  final dynamic neighbour;
  final dynamic complement;
  final dynamic city;
  final dynamic state;

  const AddVideoScreen({
    super.key,
    required this.address,
    required this.complement,
    required this.city,
    required this.state,
    required this.houseNumber,
    required this.neighbour,
    required this.road,
    required this.zip,
    required this.currentDv,
    required this.bankAccountDv,
    required this.bankAccountNumber,
    required this.bankCpf,
    required this.bankName,
    required this.bankType,
    required this.currentAccount,
    required this.crm,
    required this.uf,
    required this.specializations
  });

  @override
  State<AddVideoScreen> createState() => _AddVideoScreenState();
}

class _AddVideoScreenState extends State<AddVideoScreen> {
  File? _selectedVideo;
  String? _thumbnailPath;
  String? _videoName;
  String? _videoDuration;
  bool isLoading = false;

  void _openVideoBottomSheet() async {
    final result = await showModalBottomSheet<Map<String, dynamic>>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => const VideoBottomsheet(),
    );

    if (result != null && result['video'] != null) {
      setState(() {
        _selectedVideo = result['video'];
        _thumbnailPath = result['thumbnail'];
        _videoName = result['name'];
        _videoDuration = result['duration'];
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.cf7f7f7,
      body: Stack(
        children: [
          SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                UIHelper.verticalSpace(40.h),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Text(
                    "Add a Presentation Video",
                    style: TextFontStyle.urbanist10W500.copyWith(
                        fontSize: 20, color: Colors.black87),
                  ),
                ),
                UIHelper.verticalSpace(20.h),
                Stack(
                  children: [
                    Image.asset(AppImages.videoImage,
                        height: 185.h, width: double.infinity, fit: BoxFit.cover),
                    Positioned(
                      right: 24,
                      top: 24,
                      child: Column(
                        children: [
                          Image.asset(AppImages.vdoLogo,
                              height: 43.h, width: 150.w),
                          UIHelper.verticalSpace(15.h),
                          Image.asset(AppImages.vdoTxt,
                              height: 58.h, width: 166.w),
                        ],
                      ),
                    ),
                  ],
                ),
                UIHelper.verticalSpace(24.h),
                const Txt(
                  text:
                  "A clear and well-recorded video helps build trust and improves communication with patients.",
                ),
                UIHelper.verticalSpace(20.h),
                const Txt(
                  text:
                  "We’ve prepared detailed instructions and a script to guide you, download them here.",
                ),
                UIHelper.verticalSpace(20.h),
                const Txt(
                  text:
                  "These materials are designed to ensure your video is professional, accurate and engaging.",
                ),
                UIHelper.verticalSpace(20.h),

                if (_selectedVideo != null)
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Row(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(6),
                          child: Image.file(
                            File(_thumbnailPath!),
                            width: 82,
                            height: 64,
                            fit: BoxFit.cover,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(_videoName ?? '',
                                style: TextStyle(
                                    fontSize: 14, fontWeight: FontWeight.w600)),
                            Text(_videoDuration ?? '',
                                style: TextStyle(color: Colors.grey)),
                          ],
                        )
                      ],
                    ),
                  ),

                const Spacer(),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: GestureDetector(
                    onTap: _openVideoBottomSheet,
                    child: Image.asset(
                      AppImages.CTA,
                      height: 44.h,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                UIHelper.verticalSpace(20.h),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: AuthButton(text: "Finish", onTap: () async {

                    setState(() {
                      isLoading = true;
                    });

                    File? videoFile = _selectedVideo ?? File('');
                    bool success = await medicalInfoVerifyApiRxRxObj.medicalVerifyApi(
                      crm: widget.crm,
                      uf: widget.uf,
                      specialization: widget.specializations,
                      cpf_bank: widget.bankCpf,
                      bank_name: widget.bankName,
                        account_type_bank: widget.bankType,
                      account_number: widget.bankAccountNumber,
                      dv: widget.bankAccountDv,
                      current_account_number: widget.currentAccount,
                      current_dv: widget.currentDv,
                      zipcode: widget.zip,
                      address: widget.address,
                      house_number: widget.houseNumber,
                      road_number: widget.road,
                      neighborhood: widget.neighbour,
                      complement: widget.complement,
                      city: widget.city,
                      state: widget.state,
                      video_path:videoFile
                    );

                    print("==================== ${widget.specializations}");

                    setState(() {
                      isLoading = false;
                    });

                    if (success) {
                      ToastUtil.showShortToast("Uploaded");
                      NavigationService.navigateTo(Routes.doctorBottomNav);
                      debugPrint('Response ======== Success ✔');
                    } else {
                      setState(() {
                        isLoading = false;
                      });

                      debugPrint('Api response ======= Unsuccessful ❌');
                    }

                  }),
                ),
                UIHelper.verticalSpace(10.h),


              ],
            ),
          ),
          if (isLoading)
            Container(
              width: double.infinity,
              height: double.infinity,
              color: Colors.black.withOpacity(0.4),
              child: const Center(
                child: CircularProgressIndicator(
                  valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                ),
              ),
            ),
        ],
      )
    );
  }
}

class Txt extends StatelessWidget {
  final String text;
  const Txt({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Text(
        text,
        style: TextFontStyle.urbanist10W400
            .copyWith(fontSize: 14, color: const Color(0xff2C2D35)),
      ),
    );
  }
}

class VideoBottomsheet extends StatefulWidget {
  const VideoBottomsheet({super.key});

  @override
  State<VideoBottomsheet> createState() => _VideoBottomsheetState();
}

class _VideoBottomsheetState extends State<VideoBottomsheet> {
  File? _videoFile;
  String? _thumbnailPath;
  String? _videoDuration;
  String? _videoName;

  Future<void> _pickVideo() async {
    final picker = ImagePicker();
    final picked = await picker.pickVideo(source: ImageSource.gallery);
    if (picked != null) {
      final file = File(picked.path);
      final fileName = file.path.split('/').last;

      final thumb = await VideoThumbnail.thumbnailFile(
        video: file.path,
        thumbnailPath: (await getTemporaryDirectory()).path,
        imageFormat: ImageFormat.JPEG,
        maxWidth: 82,
        quality: 75,
      );

      final controller = VideoPlayerController.file(file);
      await controller.initialize();
      final duration = controller.value.duration;
      controller.dispose();

      setState(() {
        _videoFile = file;
        _thumbnailPath = thumb;
        _videoDuration = _formatDuration(duration);
        _videoName = fileName;
      });
    }
  }

  String _formatDuration(Duration duration) {
    final minutes = duration.inMinutes;
    final seconds = duration.inSeconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 440.h,
      width: double.infinity,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Container(
              width: 40,
              height: 4,
              margin: const EdgeInsets.only(bottom: 16),
              decoration: BoxDecoration(
                color: Colors.grey[400],
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const Text('Upload Presentation Video',
                style: TextStyle(fontSize: 14)),
            UIHelper.verticalSpace(16.h),
            Container(
              height: 2,
              width: double.infinity,
              color: const Color(0xffe7e7e7),
            ),
            UIHelper.verticalSpace(40.h),

            /// =========== Video or Placeholder ============== ///
            GestureDetector(
              onTap: _pickVideo,
              child: Container(
                height: 64.h,
                width: double.infinity,
                padding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                decoration: BoxDecoration(
                  border: Border.all(width: 1, color: const Color(0xffcccccc)),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: _videoFile == null
                    ? Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    Icon(Icons.video_collection_outlined,
                        color: Colors.grey),
                    SizedBox(width: 8),
                    Text("Select Video",
                        style: TextStyle(color: Colors.grey)),
                  ],
                )
                    : Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(6),
                      child: Image.file(
                        File(_thumbnailPath!),
                        width: 82,
                        height: 64,
                        fit: BoxFit.cover,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(_videoName ?? '',
                              style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500)),
                          const SizedBox(height: 4),
                          Text(_videoDuration ?? '',
                              style: const TextStyle(
                                  fontSize: 11, color: Colors.grey)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            UIHelper.verticalSpace(20.h),
            AuthButton(
              text: "Confirm",
              onTap: () {
                if (_videoFile != null) {
                  Navigator.pop(context, {
                    'video': _videoFile,
                    'thumbnail': _thumbnailPath,
                    'duration': _videoDuration,
                    'name': _videoName,
                  });
                } else {
                  Navigator.pop(context);
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
