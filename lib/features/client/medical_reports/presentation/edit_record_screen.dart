import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:image_picker/image_picker.dart';
import 'package:file_picker/file_picker.dart';
import 'package:weslley_brito/assets_helper/app_colors.dart';
import 'package:weslley_brito/assets_helper/app_fonts.dart';
import 'package:weslley_brito/assets_helper/app_icons.dart';
import 'package:weslley_brito/common_widgets/auth_button.dart';
import 'package:weslley_brito/common_widgets/custom_appbar.dart';
import 'package:weslley_brito/helpers/all_routes.dart';
import 'package:weslley_brito/helpers/navigation_service.dart';
import 'package:weslley_brito/helpers/ui_helpers.dart';
import 'package:weslley_brito/assets_helper/app_image.dart';
import 'package:weslley_brito/common_widgets/custom_textfeild.dart';
import '../../../../common_widgets/loading_dialogue.dart';
import '../../../../networks/api_acess.dart';
import '../../profile/model/patients_account_model.dart';
import 'dart:io';

class EditRecordScreen extends StatefulWidget {
  final dynamic paramsId;
  final dynamic personName;
  final dynamic recordType;
  final dynamic date;
  final dynamic image;
  final dynamic filePath;

  const EditRecordScreen({
    super.key,
    required this.paramsId,
    required this.personName,
    required this.recordType,
    required this.date,
    required this.image,
    required this.filePath,
  });

  @override
  State<EditRecordScreen> createState() => _EditRecordScreenState();
}

class _EditRecordScreenState extends State<EditRecordScreen> {
  var selected = "";
  TextEditingController dateController = TextEditingController();
  String? filePath;
  XFile? pickedXFile;
  bool isLoading = false;

  Map<String, dynamic>? selectedItem;
  int? selectedAccountId;
  List<Map<String, dynamic>> dropdownItems = [];

  @override
  void initState() {
    super.initState();
    getPatientAccountsApiRxObj.getPatientAccounts();

    // ✅ Pre-fill fields from previous screen
    selected = widget.recordType ?? "";
    dateController.text = widget.date ?? "";
    filePath = widget.filePath;
  }

  // Function to handle file/image picking
  Future<void> _pickFileOrImage() async {
    final choice = await showDialog<String>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Select Option'),
          content: const Text('Would you like to pick an image or a file?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, 'image'),
              child: const Text('Pick Image'),
            ),
            TextButton(
              onPressed: () => Navigator.pop(context, 'file'),
              child: const Text('Pick File'),
            ),
            TextButton(
              onPressed: () => Navigator.pop(context, 'cancel'),
              child: const Text('Cancel'),
            ),
          ],
        );
      },
    );

    if (choice == 'image') {
      final ImagePicker picker = ImagePicker();
      final XFile? image = await picker.pickImage(source: ImageSource.gallery);
      if (image != null) {
        setState(() {
          filePath = image.path;
          pickedXFile = image;
        });
      }
    } else if (choice == 'file') {
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['pdf'],
      );
      if (result != null && result.files.single.path != null) {
        setState(() {
          filePath = result.files.single.path!;
          pickedXFile = XFile(filePath!);
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.cf7f7f7,
      body: SafeArea(
        child: Column(
          children: [
            UIHelper.verticalSpace(17.h),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: CustomAppbar(title: "Edit Medical Record"),
            ),
            UIHelper.verticalSpace(17.h),
            Container(
              color: AppColor.cFFFFFF,
              width: double.infinity,
              height: 455.h,
              child: Padding(
                padding: EdgeInsets.only(top: 16, bottom: 24, left: 24, right: 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "This Medical Record is for?",
                      style: TextFontStyle.urbanist10W500
                          .copyWith(fontSize: 14.sp, color: AppColor.c000000),
                    ),
                    UIHelper.verticalSpace(10.h),

                    /// =========================== dropdown ================== ///
                    StreamBuilder<PatientAccountsModel>(
                      stream: getPatientAccountsApiRxObj.dataFetcher,
                      builder: (context, snapshot) {
                        if (snapshot.connectionState == ConnectionState.waiting) {
                          return const CircularProgressIndicator();
                        } else if (snapshot.hasError) {
                          return const Text("Error loading accounts");
                        } else if (!snapshot.hasData) {
                          return const Text("No data");
                        }

                        final familyMembers = snapshot.data!.data!.familyMembers;

                        dropdownItems.clear();
                        dropdownItems.add({
                          'id': -1,
                          'name': 'Myself',
                          'image': null,
                        });

                        if (familyMembers != null) {
                          dropdownItems.addAll(familyMembers.map((e) => {
                            'id': e.id,
                            'name': e.name ?? '',
                            'image': (e.profilePhoto ?? '').isNotEmpty
                                ? e.profilePhoto
                                : AppImages.placeHolder,
                          }));
                        }

                        // ✅ Auto-select dropdown if matches personName
                        if (selectedAccountId == null && widget.personName != null) {
                          final matched = dropdownItems.firstWhere(
                                (item) => item['name'] == widget.personName,
                            orElse: () => {'id': -1},
                          );
                          selectedAccountId = matched['id'];
                        }

                        return Container(
                          padding: const EdgeInsets.symmetric(vertical: 7, horizontal: 12),
                          decoration: BoxDecoration(
                            border: Border.all(color: const Color(0xFFE0E0E0)),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: DropdownButtonHideUnderline(
                            child: DropdownButton<int>(
                              value: selectedAccountId,
                              hint: const Text('Select One'),
                              icon: const Icon(Icons.keyboard_arrow_down),
                              isExpanded: true,
                              onChanged: (int? selectedId) {
                                setState(() {
                                  selectedAccountId = selectedId;
                                  selectedItem = dropdownItems.firstWhere(
                                          (item) => item['id'] == selectedId);
                                });
                              },
                              items: dropdownItems.map((item) {
                                return DropdownMenuItem<int>(
                                  value: item['id'],
                                  child: Row(
                                    children: [
                                      if (item['id'] != -1) ...[
                                        item['image'].toString().startsWith("http")
                                            ? Image.network(
                                          item['image'],
                                          width: 40,
                                          height: 40,
                                          errorBuilder: (_, __, ___) =>
                                              Image.asset(AppImages.placeHolder,
                                                  width: 40, height: 40),
                                        )
                                            : Image.asset(item['image'],
                                            width: 40, height: 40),
                                        const SizedBox(width: 8),
                                      ],
                                      Text(item['name']),
                                    ],
                                  ),
                                );
                              }).toList(),
                            ),
                          ),
                        );
                      },
                    ),
                    UIHelper.verticalSpace(12.h),
                    Text(
                      "Record type",
                      style: TextFontStyle.urbanist10W500
                          .copyWith(fontSize: 14.sp, color: AppColor.c000000),
                    ),
                    UIHelper.verticalSpace(10.h),

                    /// ============================== record type ========================= ///
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        GestureDetector(
                          onTap: () {
                            setState(() {
                              selected = "Prescription";
                            });
                          },
                          child: recordType(
                            title: "Prescription",
                            icon: AppIcons.reportSvg,
                            containerColor: selected.toLowerCase() == "prescription"
                                ? const Color(0xfff7f4ff)
                                : Colors.transparent,
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            setState(() {
                              selected = "Report";
                            });
                          },
                          child: recordType(
                            title: "Report",
                            icon: AppIcons.report,
                            containerColor: selected.toLowerCase() == "report"
                                ? const Color(0xfff7f4ff)
                                : Colors.transparent,
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            setState(() {
                              selected = "Vaccination";
                            });
                          },
                          child: recordType(
                            title: "Vaccination",
                            icon: AppIcons.vaccination,
                            containerColor: selected.toLowerCase() == "vaccination"
                                ? const Color(0xfff7f4ff)
                                : Colors.transparent,
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            setState(() {
                              selected = "Receipt";
                            });
                          },
                          child: recordType(
                            title: "Receipt",
                            icon: AppIcons.recipt,
                            containerColor: selected.toLowerCase() == "receipt"
                                ? const Color(0xfff7f4ff)
                                : Colors.transparent,
                          ),
                        ),
                      ],
                    ),
                    UIHelper.verticalSpace(12.h),
                    Text(
                      "Date of Record",
                      style: TextFontStyle.urbanist10W500
                          .copyWith(fontSize: 14.sp, color: AppColor.c000000),
                    ),
                    UIHelper.verticalSpace(10.h),

                    /// ================================= date picker ============================= ///
                    CustomTextField(
                      controller: dateController,
                      read: true,
                      rightIcon: AppIcons.calendarIcon,
                      onRightTap: () async {
                        FocusScope.of(context).requestFocus(FocusNode());
                        DateTime? pickedDate = await showDatePicker(
                          context: context,
                          initialDate: DateTime.now(),
                          firstDate: DateTime(1970),
                          lastDate: DateTime(2100),
                        );
                        if (pickedDate != null) {
                          dateController.text =
                          "${pickedDate.year}-${pickedDate.month.toString().padLeft(2, '0')}-${pickedDate.day.toString().padLeft(2, '0')}";
                        }
                      },
                      hintText: "DD/MM/YYYY",
                      fieldColor: Colors.transparent,
                      borderColor: const Color(0xffebebeb),
                      height: 45.h,
                    ),
                    UIHelper.verticalSpace(40.h),

                    /// ============================== upload file ======================== ///
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        GestureDetector(
                          onTap: _pickFileOrImage,
                          child: filePath != null &&
                              (filePath!.endsWith('.jpg') ||
                                  filePath!.endsWith('.png'))
                              ? Image.file(
                            File(filePath!),
                            height: 72.h,
                            width: 110.w,
                            fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) => Image.asset(
                              AppImages.uploadPlaceHolder,
                              height: 72.h,
                              width: 110.w,
                            ),
                          )
                              : (filePath != null &&
                              filePath!.toLowerCase().startsWith('http'))
                              ? Image.network(
                            filePath!,
                            height: 72.h,
                            width: 110.w,
                            fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) => Image.asset(
                              AppImages.uploadPlaceHolder,
                              height: 72.h,
                              width: 110.w,
                            ),
                          )
                              : Image.asset(
                            AppImages.uploadPlaceHolder,
                            height: 72.h,
                            width: 110.w,
                          ),
                        ),
                        UIHelper.horizontalSpace(8.w),
                        Expanded(
                          child: Text(
                            filePath != null
                                ? filePath!.split('/').last
                                : "Upload PDF/Image of record",
                            style: TextFontStyle.urbanist10W400.copyWith(
                              fontSize: 16.sp,
                              color: AppColor.c000000,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            UIHelper.verticalSpace(100.h),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: AuthButton(
                text: "Edit Record",
                onTap: () async {
                  print(pickedXFile?.path.toString());
                  print(selected.toString());
                  print(selectedAccountId.toString());

                  if (selected.isEmpty ||
                      dateController.text.isEmpty ||
                      filePath == null) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                          content:
                          Text("Please fill all the required fields")),
                    );
                    return;
                  }

                  setState(() {
                    isLoading = true;
                  });

                  if (isLoading) {
                    showDialog(
                      context: context,
                      barrierDismissible: false,
                      builder: (_) => const LoadingDialog(
                        loadText: "Uploading...",
                      ),
                    );
                  }

                  bool success = await editMedicalRecordApiRxObj.editMedicalRecord(
                    record_type: selected,
                    paramsId: widget.paramsId,
                    record_date: dateController.text,
                    file_path: pickedXFile,
                    patient_member_id: selectedAccountId == null ||
                        selectedAccountId == -1
                        ? ""
                        : selectedAccountId.toString(),
                  );

                  setState(() {
                    isLoading = false;
                  });
                  Navigator.of(context).pop();

                  if (success) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Record updated successfully")),
                    );
                    Future.delayed(const Duration(seconds: 2));
                    NavigationService.navigateTo(Routes.clientBottomNav);
                    debugPrint('Edit ======== Success ✔');
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Failed to update record")),
                    );
                    debugPrint('Edit ======= Unsuccessful ❌');
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class recordType extends StatelessWidget {
  final String title;
  final dynamic icon;
  final dynamic containerColor;
  const recordType({
    super.key,
    required this.title,
    required this.icon,
    this.containerColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 66.h,
      color: containerColor ?? Colors.transparent,
      child: Column(
        children: [
          SvgPicture.asset(
            icon,
            height: 40.h,
            width: 35.w,
          ),
          UIHelper.verticalSpace(4.h),
          Text(
            title,
            style: TextFontStyle.urbanist10W400.copyWith(
              fontSize: 12,
              color: AppColor.c000000,
            ),
          ),
        ],
      ),
    );
  }
}
