import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'package:weslley_brito/assets_helper/app_image.dart';
import 'package:weslley_brito/helpers/all_routes.dart';
import 'package:weslley_brito/helpers/navigation_service.dart';
import 'package:weslley_brito/networks/api_acess.dart';
import '../../../../assets_helper/app_colors.dart';
import '../../../../assets_helper/app_fonts.dart';
import '../../../../assets_helper/app_icons.dart';
import '../../../../common_widgets/auth_button.dart';
import '../../../../common_widgets/custom_appbar.dart';
import '../../../../common_widgets/custom_textfeild.dart';
import '../../../../common_widgets/loading_dialogue.dart';
import '../../../../helpers/ui_helpers.dart';

class ClientEditFamilyScreen extends StatefulWidget {
  final dynamic paramsId;
  const ClientEditFamilyScreen({super.key, required this.paramsId});

  @override
  State<ClientEditFamilyScreen> createState() => _ClientEditFamilyScreenState();
}

class _ClientEditFamilyScreenState extends State<ClientEditFamilyScreen> {

  bool isLoading = false;
  var selectedGender = "";
  final ImagePicker _picker = ImagePicker();
  XFile? _selectedImage;
  TextEditingController dateController = TextEditingController();
  TextEditingController cpfController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  TextEditingController relationController = TextEditingController();

  Future<void> _pickImage(ImageSource source) async {
    final XFile? pickedFile = await _picker.pickImage(source: source);

    if (pickedFile != null) {
      setState(() {
        _selectedImage = pickedFile;
      });
    }
  }

  void _showPicker(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (BuildContext bc) {
        return SafeArea(
          child: Wrap(
            children: <Widget>[
              ListTile(
                leading: const Icon(Icons.photo_library),
                title: const Text('Gallery'),
                onTap: () {
                  _pickImage(ImageSource.gallery);
                  Navigator.of(context).pop();
                },
              ),
              ListTile(
                leading: const Icon(Icons.camera),
                title: const Text('Camera'),
                onTap: () {
                  _pickImage(ImageSource.camera);
                  Navigator.of(context).pop();
                },
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.cf7f7f7,
      body: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  UIHelper.verticalSpace(17.h),
                  CustomAppbar(title: "Edit Family Member"),
                  UIHelper.verticalSpace(30.h),
                  Row(
                    children: [
                      GestureDetector(
                        onTap: () {
                          _showPicker(context);
                        },
                        // MODIFICATION START
                        child: _selectedImage != null &&
                            _selectedImage!.path.isNotEmpty
                            ? ClipRRect(
                          borderRadius: BorderRadius.circular(4),
                          child: Image.file(
                            File(_selectedImage!.path),
                            height: 72.h,
                            width: 120.w,
                            fit: BoxFit.cover,
                          ),
                        )
                            : Image.asset(
                          AppImages.imgPlaceholder,
                          height: 72.h,
                          width: 120.w,
                        ),
                        // MODIFICATION END
                      ),
                      UIHelper.horizontalSpace(8.w),
                      Text(
                        "Set profile photo",
                        style: TextFontStyle.urbanist10W500.copyWith(
                          fontSize: 14.sp,
                          color: AppColor.c000000,
                        ),
                      ),
                    ],
                  ),
                  UIHelper.verticalSpace(32.h),
                  Text(
                    "Personal Information",
                    style: TextFontStyle.urbanist10W600.copyWith(
                      fontSize: 16.sp,
                      color: AppColor.c000000,
                    ),
                  ),
                  UIHelper.verticalSpace(18.h),

                  /// ======================= Full name ====================== ///
                  Text(
                    "Full Name",
                    style: TextFontStyle.urbanist10W500
                        .copyWith(fontSize: 16.sp, color: AppColor.c071431),
                  ),
                  UIHelper.verticalSpace(8.h),
                  CustomTextField(
                    controller: nameController,
                    hintText: "Enter your full name",
                    fieldColor: Colors.white,
                    borderColor: Color(0xffebebeb),
                    height: 44.h,
                  ),
                  UIHelper.verticalSpace(16.h),

                  /// ======================= Relation, Birth Date ====================== ///
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Date of Birth",
                              style: TextFontStyle.urbanist10W500
                                  .copyWith(fontSize: 16.sp, color: AppColor.c071431),
                            ),
                            UIHelper.verticalSpace(8.h),
                            CustomTextField(
                              controller: dateController,
                              read: true,
                              rightIcon: AppIcons.calendarIcon,
                              onRightTap: () async {
                                FocusScope.of(context).requestFocus(
                                    FocusNode()); // Close keyboard if open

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
                              hintText: "DD/MM/YYY",
                              fieldColor: Colors.transparent,
                              borderColor: Color(0xffebebeb),
                              height: 45.h,
                            ),
                          ],
                        ),
                      ),
                      UIHelper.horizontalSpace(20.w),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Relationship",
                              style: TextFontStyle.urbanist10W500
                                  .copyWith(fontSize: 16.sp, color: AppColor.c071431),
                            ),
                            UIHelper.verticalSpace(8.h),
                            CustomTextField(
                              controller: relationController,
                              hintText: "Child?",
                              fieldColor: Colors.white,
                              borderColor: Color(0xffebebeb),
                              height: 45.h,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  UIHelper.verticalSpace(16.h),

                  /// ======================= CPF ====================== ///
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Codastro de Pessoas Fisicas (CPF)",
                              style: TextFontStyle.urbanist10W500
                                  .copyWith(fontSize: 16.sp, color: AppColor.c071431),
                            ),
                            UIHelper.verticalSpace(8.h),
                            CustomTextField(
                              controller: cpfController,
                              hintText: "99.99.99",
                              fieldColor: Colors.white,
                              borderColor: Color(0xffebebeb),
                              height: 45.h,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  UIHelper.verticalSpace(16.h),

                  /// ============================    Gender ================ ///

                  Text(
                    "Gender",
                    style: TextFontStyle.urbanist10W500
                        .copyWith(fontSize: 16.sp, color: AppColor.c071431),
                  ),
                  UIHelper.verticalSpace(8.h),
                  Row(
                    children: [
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            setState(() {
                              selectedGender = "male";
                            });
                          },
                          child: Container(
                            height: 46.h,
                            width: double.infinity,
                            decoration: BoxDecoration(
                                color: selectedGender == "male"
                                    ? Color(0xfff3effe)
                                    : Colors.white,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                    width: 1,
                                    color: selectedGender == "male"
                                        ? Color(0xffa037fe)
                                        : AppColor.cE8E8E8)),
                            child: Center(
                              child: Text(
                                "Male",
                                style: TextFontStyle.urbanist10W400.copyWith(
                                    fontSize: 14.sp, color: AppColor.c757575),
                              ),
                            ),
                          ),
                        ),
                      ),
                      UIHelper.horizontalSpace(8.w),
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            setState(() {
                              selectedGender = "female";
                            });
                          },
                          child: Container(
                            height: 46.h,
                            width: double.infinity,
                            decoration: BoxDecoration(
                                color: selectedGender == "female"
                                    ? Color(0xfff3effe)
                                    : Colors.white,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                    width: 1,
                                    color: selectedGender == "female"
                                        ? Color(0xffa037fe)
                                        : AppColor.cE8E8E8)),
                            child: Center(
                              child: Text(
                                "Female",
                                style: TextFontStyle.urbanist10W400.copyWith(
                                    fontSize: 14.sp, color: AppColor.c757575),
                              ),
                            ),
                          ),
                        ),
                      ),
                      UIHelper.horizontalSpace(8.w),
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            setState(() {
                              selectedGender = "other";
                            });
                          },
                          child: Container(
                            height: 46.h,
                            width: double.infinity,
                            decoration: BoxDecoration(
                                color: selectedGender == "other"
                                    ? Color(0xfff3effe)
                                    : Colors.white,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                    width: 1,
                                    color: selectedGender == "other"
                                        ? Color(0xffa037fe)
                                        : AppColor.cE8E8E8)),
                            child: Center(
                              child: Text(
                                "Other",
                                style: TextFontStyle.urbanist10W400.copyWith(
                                    fontSize: 14.sp, color: AppColor.c757575),
                              ),
                            ),
                          ),
                        ),
                      ),
                      UIHelper.horizontalSpace(8.w),
                    ],
                  ),

                  UIHelper.verticalSpace(80.h),

                  AuthButton(
                    text: "Update",
                    onTap: () async {

                      if(nameController.text.isEmpty ||
                          dateController.text.isEmpty ||
                          relationController.text.isEmpty ||
                          cpfController.text.isEmpty ||
                          selectedGender == ""
                      ) {
                        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Please fill all the information correctly")));
                      } else {

                        setState(() {
                          isLoading = true;
                        });

                        if(isLoading == true) { showDialog(
                          context: context,
                          barrierDismissible: false,
                          builder: (_) => const LoadingDialog(
                            loadText: "Updating...",
                          ),
                        );
                        }

                        XFile? avatarFile = _selectedImage ?? XFile('');
                        bool success = await editFamilyMemberApiRxObj.editFamilyMember(
                            date_of_birth: dateController.text,
                            name: nameController.text,
                            relationship: relationController.text,
                            cpf: cpfController.text,
                            gender: selectedGender,
                            profile_photo: avatarFile,
                          paramsId: widget.paramsId.toString()
                        );

                        setState(() {
                          isLoading = false;
                        });
                        Navigator.of(context).pop();

                        if (success) {
                          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Updated Successfully")));
                          Future.delayed(Duration(seconds: 2));
                          NavigationService.navigateTo(Routes.clientBottomNav);
                          debugPrint('Add ======== Success ✔');

                        } else {
                          debugPrint('Add ======= Unsuccessful ❌');
                        }

                      }

                    },
                    isButton: true,
                  ),
                  UIHelper.verticalSpace(20.h),
                ],
              ),
            ),
          )),
    );
  }
}
