import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:image_picker/image_picker.dart';
import 'package:weslley_brito/assets_helper/app_colors.dart';
import 'package:weslley_brito/assets_helper/app_image.dart';
import 'package:weslley_brito/common_widgets/auth_button.dart';
import 'package:weslley_brito/helpers/ui_helpers.dart';
import 'package:weslley_brito/networks/api_acess.dart';
import 'dart:io';
import '../../../../assets_helper/app_fonts.dart';
import '../../../../assets_helper/app_icons.dart';
import '../../../../common_widgets/custom_textfeild.dart';
import '../../../../common_widgets/loading_dialogue.dart';
import '../../../../helpers/all_routes.dart';
import '../../../../helpers/navigation_service.dart';
import 'package:image_picker/image_picker.dart' as img_picker;

import '../../../../helpers/toast.dart';

class DoctorEditProfileScreen extends StatefulWidget {
  final String? profilePicture;
  final String? userName;
  final String? email;
  final String? phoneNumber;
  final String? dateOfBirth;
  final String cpf;
  final String? selectedGender;
  final String? serve;
  final String? monthlyIncome;
  final String? annualIncomeCompany;
  final String? companyPhone;
  final String? companyName;
  final String? zipcode;
  final String? street;
  final String? number;
  final String? neighborhood;
  final String? complement;
  final String? city;
  final String? state;

  const DoctorEditProfileScreen({
    super.key,
    this.profilePicture,
    this.userName,
    this.email,
    this.phoneNumber,
    this.dateOfBirth,
    required this.cpf,
    this.selectedGender,
    this.serve,
    this.monthlyIncome,
    this.annualIncomeCompany,
    this.companyPhone,
    this.companyName,
    this.zipcode,
    this.street,
    this.number,
    this.neighborhood,
    this.complement,
    this.city,
    this.state,
  });

  @override
  State<DoctorEditProfileScreen> createState() => _DoctorEditProfileScreenState();
}

class _DoctorEditProfileScreenState extends State<DoctorEditProfileScreen> {
  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController dobController = TextEditingController();
  TextEditingController cpfController = TextEditingController();
  TextEditingController monthlyIncomeController = TextEditingController();
  TextEditingController annualIncomeController = TextEditingController();
  TextEditingController phoneNumberController = TextEditingController();
  TextEditingController companyController = TextEditingController();
  TextEditingController zipCodeController = TextEditingController();
  TextEditingController addressController = TextEditingController();
  TextEditingController houseNumberController = TextEditingController();
  TextEditingController roadController = TextEditingController();
  TextEditingController neighborhoodController = TextEditingController();
  TextEditingController complementController = TextEditingController();
  TextEditingController cityController = TextEditingController();
  TextEditingController stateController = TextEditingController();

  String selectedGender = "male";
  String serve = "individual";
  bool isLoading = false;

  final ImagePicker _picker = ImagePicker();
  XFile? _selectedImage;

  Future<void> _pickImage(img_picker.ImageSource source) async {
    final img_picker.XFile? pickedFile = await _picker.pickImage(source: source);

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
                  _pickImage(img_picker.ImageSource.gallery);
                  Navigator.of(context).pop();
                },
              ),
              ListTile(
                leading: const Icon(Icons.camera),
                title: const Text('Camera'),
                onTap: () {
                  _pickImage(img_picker.ImageSource.camera);
                  Navigator.of(context).pop();
                },
              ),
            ],
          ),
        );
      },
    );
  }

  // Save button handler
  void _handleSave() async {
    // Validate inputs
    if (nameController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter your full name')),
      );
      return;
    }

    // Prepare data to send to API
    final updatedData = {
      'profilePicture': _selectedImage?.path ?? widget.profilePicture ?? 'N/A',
      'userName': nameController.text,
      'email': widget.email ?? 'N/A',
      'phoneNumber': phoneNumberController.text,
      'dateOfBirth': dobController.text,
      'cpf': cpfController.text,
      'gender': selectedGender,
      'serveAs': serve,
      'monthlyIncome': monthlyIncomeController.text,
      'annualIncomeCompany': annualIncomeController.text,
      'companyPhone': phoneNumberController.text,
      'companyName': companyController.text,
      'zipcode': zipCodeController.text,
      'street': addressController.text,
      'number': houseNumberController.text,
      'neighborhood': neighborhoodController.text,
      'complement': complementController.text,
      'city': cityController.text,
      'state': stateController.text,
    };

    // TODO: Call your API service to save the updated data
    // Example: getDoctorProfileDetailsRxObj.updateDoctorProfile(updatedData);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Profile updated successfully')),
    );
    NavigationService.goBack;
  }

  @override
  void initState() {
    super.initState();

    nameController.text = widget.userName ?? '';
    dobController.text = widget.dateOfBirth ?? '';
    emailController.text = widget.email ?? "";
    cpfController.text = widget.cpf ;
    monthlyIncomeController.text = widget.monthlyIncome ?? '';
    annualIncomeController.text = widget.annualIncomeCompany ?? '';
    phoneNumberController.text = widget.phoneNumber ?? '';
    companyController.text = widget.companyName ?? '';
    zipCodeController.text = widget.zipcode ?? '';
    addressController.text = widget.street ?? '';
    houseNumberController.text = widget.number ?? '';
    roadController.text = widget.street ?? '';
    neighborhoodController.text = widget.neighborhood ?? '';
    complementController.text = widget.complement ?? '';
    cityController.text = widget.city ?? '';
    stateController.text = widget.state ?? '';

    selectedGender = widget.selectedGender ?? 'male';
    serve = widget.serve ?? 'individual';

    // Print data for debugging
    print('userName: ${widget.userName ?? "N/A"}');
    print('dateOfBirth: ${widget.dateOfBirth ?? "N/A"}');
    print('cpf: ${widget.cpf }');
    print('monthlyIncome: ${widget.monthlyIncome ?? "N/A"}');
    print('annualIncomeCompany: ${widget.annualIncomeCompany ?? "N/A"}');
    print('phoneNumber: ${widget.phoneNumber ?? "N/A"}');
    print('companyName: ${widget.companyName ?? "N/A"}');
    print('zipcode: ${widget.zipcode ?? "N/A"}');
    print('street: ${widget.street ?? "N/A"}');
    print('number: ${widget.number ?? "N/A"}');
    print('neighborhood: ${widget.neighborhood ?? "N/A"}');
    print('complement: ${widget.complement ?? "N/A"}');
    print('city: ${widget.city ?? "N/A"}');
    print('state: ${widget.state ?? "N/A"}');
    print('profilePicture: ${widget.profilePicture ?? "N/A"}');
    print('selectedGender: ${widget.selectedGender ?? "N/A"}');
    print('serve: ${widget.serve ?? "N/A"}');
    print('email: ${widget.email ?? "N/A"}');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.cf7f7f7,
      body: SafeArea(
        child: Column(
          children: [
            UIHelper.verticalSpace(17.h),

            /// ================ App bar ================== ///
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () {
                      NavigationService.goBack;
                    },
                    child: SvgPicture.asset(
                      AppIcons.appBarArrow,
                      height: 24.h,
                      width: 24.w,
                    ),
                  ),
                  UIHelper.horizontalSpace(12.w),
                  Text(
                    "Edit Profile",
                    style: TextFontStyle.urbanist10W600.copyWith(
                      fontSize: 16.sp,
                      color: AppColor.c000000,
                    ),
                  ),
                ],
              ),
            ),
            UIHelper.verticalSpace(10.h),

            Expanded(child: SingleChildScrollView(
              child: Column(
                children: [
                  UIHelper.verticalSpace(40.h),

                  /// ================== Profile Photo =================== ///
                  GestureDetector(
                    onTap: () {
                      _showPicker(context);
                    },
                    child: Stack(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: _selectedImage != null
                              ? Image.file(
                            File(_selectedImage!.path),
                            height: 100.h,
                            width: 100.w,
                            fit: BoxFit.cover,
                          )
                              : (widget.profilePicture != null &&
                              widget.profilePicture != "N/A" &&
                              widget.profilePicture!.isNotEmpty
                              ? Image.network(
                            widget.profilePicture!,
                            height: 100.h,
                            width: 100.w,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) =>
                                Image.asset(
                                  AppImages.doctorAvatar,
                                  height: 100.h,
                                  width: 100.w,
                                ),
                          )
                              : Image.asset(
                            AppImages.doctorAvatar,
                            height: 100.h,
                            width: 100.w,
                          )),
                        ),
                        Positioned(
                          left: 0,
                          right: 0,
                          top: 0,
                          bottom: 0,
                          child: Center(
                            child: Image.asset(
                              AppImages.blurCamera,
                              height: 24.h,
                              width: 24.w,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  UIHelper.verticalSpace(16.h),
                  Text(
                    "Change Profile Photo",
                    style: TextFontStyle.urbanist10W400.copyWith(
                      fontSize: 14.sp,
                      color: AppColor.c000000,
                    ),
                  ),
                  UIHelper.verticalSpace(32.h),

                  /// ===================== Account Information ====================== ///
                  Container(
                    color: AppColor.cFFFFFF,
                    width: double.infinity,
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 24, vertical: 18),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Account Information",
                            style: TextFontStyle.urbanist10W600
                                .copyWith(fontSize: 16.sp, color: AppColor.c000000),
                          ),
                          UIHelper.verticalSpace(18.h),
                          SameText(txt: "Full Name"),
                          UIHelper.verticalSpace(10.h),
                          SameField(
                            hintText: "Elizabeth Olsen",
                            controller: nameController,
                          ),
                          UIHelper.verticalSpace(16.h),
                          SameText(txt: "Email"),
                          UIHelper.verticalSpace(10.h),
                          SameField(
                            hintText: widget.email ?? "N/A",
                            controller: TextEditingController(text: widget.email ?? 'N/A'),
                            enabled: false,
                          ),
                          UIHelper.verticalSpace(16.h),
                          SameText(txt: "Phone Number"),
                          UIHelper.verticalSpace(10.h),
                          SameField(
                            hintText: "2416735121",
                            controller: phoneNumberController,
                            enabled: false,
                          ),
                        ],
                      ),
                    ),
                  ),
                  UIHelper.verticalSpace(24.h),

                  /// ===================== Personal Information ====================== ///
                  Container(
                    color: AppColor.cFFFFFF,
                    width: double.infinity,
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 24, vertical: 18),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Personal Information",
                            style: TextFontStyle.urbanist10W600
                                .copyWith(fontSize: 16.sp, color: AppColor.c000000),
                          ),
                          UIHelper.verticalSpace(18.h),
                          SameText(txt: "Date of Birth"),
                          UIHelper.verticalSpace(10.h),
                          CustomTextField(
                            controller: dobController,
                            read: true,
                            rightIcon: AppIcons.calendarIcon,
                            onRightTap: () async {
                              FocusScope.of(context)
                                  .requestFocus(FocusNode()); // Close keyboard if open

                              DateTime? pickedDate = await showDatePicker(
                                context: context,
                                initialDate: DateTime.now(),
                                firstDate: DateTime(1970),
                                lastDate: DateTime(2100),
                              );

                              if (pickedDate != null) {
                                dobController.text =
                                "${pickedDate.year}-${pickedDate.month.toString().padLeft(2, '0')}-${pickedDate.day.toString().padLeft(2, '0')}";
                              }
                            },
                            hintText: "DD/MM/YYY",
                            fieldColor: Colors.transparent,
                            borderColor: Color(0xffebebeb),
                            height: 45.h,
                          ),
                          UIHelper.verticalSpace(16.h),
                          SameText(txt: "CPF"),
                          UIHelper.verticalSpace(10.h),
                          SameField(
                            hintText: "123.456.789-00",
                            enabled: false,
                            controller: cpfController,
                          ),
                          UIHelper.verticalSpace(16.h),
                          SameText(txt: "Gender"),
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
                                            : AppColor.cE8E8E8,
                                      ),
                                    ),
                                    child: Center(
                                      child: Text(
                                        "Male",
                                        style: TextFontStyle.urbanist10W400.copyWith(
                                          fontSize: 14.sp,
                                          color: AppColor.c757575,
                                        ),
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
                                            : AppColor.cE8E8E8,
                                      ),
                                    ),
                                    child: Center(
                                      child: Text(
                                        "Female",
                                        style: TextFontStyle.urbanist10W400.copyWith(
                                          fontSize: 14.sp,
                                          color: AppColor.c757575,
                                        ),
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
                                            : AppColor.cE8E8E8,
                                      ),
                                    ),
                                    child: Center(
                                      child: Text(
                                        "Other",
                                        style: TextFontStyle.urbanist10W400.copyWith(
                                          fontSize: 14.sp,
                                          color: AppColor.c757575,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              UIHelper.horizontalSpace(8.w),
                            ],
                          ),
                          UIHelper.verticalSpace(16.h),
                          SameText(txt: "I’ll serve as?"),
                          UIHelper.verticalSpace(8.h),
                          Row(
                            children: [
                              Expanded(
                                child: GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      serve = "individual";
                                    });
                                  },
                                  child: Container(
                                    height: 46.h,
                                    width: double.infinity,
                                    decoration: BoxDecoration(
                                      color: serve == "individual"
                                          ? Color(0xfff3effe)
                                          : Colors.white,
                                      borderRadius: BorderRadius.circular(12),
                                      border: Border.all(
                                        width: 1,
                                        color: serve == "individual"
                                            ? Color(0xffa037fe)
                                            : AppColor.cE8E8E8,
                                      ),
                                    ),
                                    child: Center(
                                      child: Text(
                                        "Individual",
                                        style: TextFontStyle.urbanist10W400.copyWith(
                                          fontSize: 14.sp,
                                          color: AppColor.c757575,
                                        ),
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
                                      serve = "legalEntity";
                                    });
                                  },
                                  child: Container(
                                    height: 46.h,
                                    width: double.infinity,
                                    decoration: BoxDecoration(
                                      color: serve == "legalEntity"
                                          ? Color(0xfff3effe)
                                          : Colors.white,
                                      borderRadius: BorderRadius.circular(12),
                                      border: Border.all(
                                        width: 1,
                                        color: serve == "legalEntity"
                                            ? Color(0xffa037fe)
                                            : AppColor.cE8E8E8,
                                      ),
                                    ),
                                    child: Center(
                                      child: Text(
                                        "Legal Entity",
                                        style: TextFontStyle.urbanist10W400.copyWith(
                                          fontSize: 14.sp,
                                          color: AppColor.c757575,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              UIHelper.horizontalSpace(8.w),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  UIHelper.verticalSpace(24.h),

                  /// ===================== Legal Information ====================== ///
                  Container(
                    color: AppColor.cFFFFFF,
                    width: double.infinity,
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 24, vertical: 18),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Legal Information",
                            style: TextFontStyle.urbanist10W600
                                .copyWith(fontSize: 16.sp, color: AppColor.c000000),
                          ),
                          UIHelper.verticalSpace(18.h),
                          SameText(txt: "Monthly Income"),
                          UIHelper.verticalSpace(10.h),
                          SameField(
                            hintText: "245121",
                            controller: monthlyIncomeController,
                          ),
                          UIHelper.verticalSpace(16.h),
                          SameText(txt: "Annual Income of the Company"),
                          UIHelper.verticalSpace(10.h),
                          SameField(
                            hintText: "245121",
                            controller: annualIncomeController,
                          ),
                          UIHelper.verticalSpace(16.h),
                          SameText(txt: "Company Telephone Number"),
                          UIHelper.verticalSpace(10.h),
                          SameField(
                            hintText: "2416735121",
                            controller: phoneNumberController,
                          ),
                          UIHelper.verticalSpace(16.h),
                          SameText(txt: "Business Name of the Company"),
                          UIHelper.verticalSpace(10.h),
                          SameField(
                            hintText: "Company Name",
                            controller: companyController,
                          ),
                        ],
                      ),
                    ),
                  ),
                  UIHelper.verticalSpace(24.h),

                  /// =============== Address Information ================== ///
                  Container(
                    color: AppColor.cFFFFFF,
                    width: double.infinity,
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 24, vertical: 18),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Address Information",
                            style: TextFontStyle.urbanist10W600
                                .copyWith(fontSize: 16.sp, color: AppColor.c000000),
                          ),
                          UIHelper.verticalSpace(18.h),
                          SameText(txt: "Zipcode"),
                          UIHelper.verticalSpace(10.h),
                          SameField(
                            hintText: "1200",
                            controller: zipCodeController,
                          ),
                          UIHelper.verticalSpace(16.h),
                          SameText(txt: "Address"),
                          UIHelper.verticalSpace(10.h),
                          SameField(
                            hintText: "Enter Your Address",
                            controller: addressController,
                          ),
                          UIHelper.verticalSpace(16.h),
                          Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    SameText(txt: "House Number"),
                                    UIHelper.verticalSpace(10.h),
                                    SameField(
                                      hintText: "24",
                                      controller: houseNumberController,
                                    ),
                                  ],
                                ),
                              ),
                              UIHelper.horizontalSpace(16.w),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    SameText(txt: "Road"),
                                    UIHelper.verticalSpace(10.h),
                                    SameField(
                                      hintText: "45",
                                      controller: roadController,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          UIHelper.verticalSpace(16.h),
                          Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    SameText(txt: "Neighborhood"),
                                    UIHelper.verticalSpace(10.h),
                                    SameField(
                                      hintText: "Santos",
                                      controller: neighborhoodController,
                                    ),
                                  ],
                                ),
                              ),
                              UIHelper.horizontalSpace(16.w),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    SameText(txt: "Complement"),
                                    UIHelper.verticalSpace(10.h),
                                    SameField(
                                      hintText: "Ondolio",
                                      controller: complementController,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          UIHelper.verticalSpace(16.h),
                          Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    SameText(txt: "City"),
                                    UIHelper.verticalSpace(10.h),
                                    SameField(
                                      hintText: "Rio",
                                      controller: cityController,
                                    ),
                                  ],
                                ),
                              ),
                              UIHelper.horizontalSpace(16.w),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    SameText(txt: "State"),
                                    UIHelper.verticalSpace(10.h),
                                    SameField(
                                      hintText: "Rio de Janeiro",
                                      controller: stateController,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  UIHelper.verticalSpace(24.h),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 24),
                    child: AuthButton(
                      text: "Save",
                      onTap: () async {

                        setState(() {
                          isLoading = true;
                        });

                        if (isLoading == true) {
                          showDialog(
                            context: context,
                            barrierDismissible: false,
                            builder: (_) => const LoadingDialog(
                              loadText: "Updating...",
                            ),
                          );
                        }





                        XFile? avatarFile = _selectedImage ?? XFile('');





                        bool success = await editDoctorProfileApiRxObj.editProfile(
                          name: nameController.text,
                          email: emailController.text,
                          phone_number: phoneNumberController.text,
                          date_of_birth: dobController.text,
                          cpf: cpfController.text,
                          gender: selectedGender.toString(),
                          account_type: serve.toString(),
                          monthly_income: monthlyIncomeController.text,
                          annual_income_company: annualIncomeController.text,
                          company_phone: phoneNumberController.text,
                          company_name: companyController.text,
                          zipcode: zipCodeController.text,
                          number: houseNumberController.text,
                          street: roadController.text,
                          neighborhood: neighborhoodController.text,
                          complement: complementController.text,
                          city: cityController.text,
                          state: stateController.text,
                          profile_picture: avatarFile,
                        );


                        Navigator.of(context, rootNavigator: true).pop();

                        if (success) {
                          setState(() {
                            isLoading = false;
                          });
                          NavigationService.navigateTo(Routes.doctorBottomNav);
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text("Edit Success")),
                          );
                        } else {
                          setState(() {
                            isLoading = false;
                          });
                          ToastUtil.showLongToast("You are failed");
                        }

                      },
                    ),
                  ),
                  UIHelper.verticalSpace(30.h),
                ],
              ),
            ),)
          ],
        )
      ),
    );
  }
}

class SameField extends StatelessWidget {
  final String hintText;
  final TextEditingController controller;
  final bool enabled;
  final VoidCallback? onTap;

  const SameField({
    super.key,
    required this.hintText,
    required this.controller,
    this.enabled = true,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 44.h,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(4),
        color: Colors.transparent,
        border: Border.all(width: 1, color: const Color(0xffe0e0e0)),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 12),
      alignment: Alignment.center,
      child: TextField(
        controller: controller,
        enabled: enabled,
        onTap: onTap,
        style: TextFontStyle.urbanist10W400.copyWith(
          fontSize: 14.sp,
          color: const Color(0xff82808F),
        ),
        decoration: InputDecoration(
          isDense: true,
          border: InputBorder.none,
          hintText: hintText,
          hintStyle: TextFontStyle.urbanist10W400.copyWith(
            fontSize: 14.sp,
            color: const Color(0xff82808F),
          ),
        ),
      ),
    );
  }
}

class SameText extends StatelessWidget {
  final String txt;
  const SameText({super.key, required this.txt});

  @override
  Widget build(BuildContext context) {
    return Text(
      txt,
      style: TextFontStyle.urbanist10W500
          .copyWith(fontSize: 14.sp, color: AppColor.c000000),
    );
  }
}