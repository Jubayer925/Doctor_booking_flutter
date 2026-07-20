import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:image_picker/image_picker.dart';
import 'package:weslley_brito/assets_helper/app_colors.dart';
import 'package:weslley_brito/common_widgets/auth_button.dart';
import 'package:weslley_brito/helpers/ui_helpers.dart';

// Your project imports
import '../../../../assets_helper/app_fonts.dart';
import '../../../../assets_helper/app_icons.dart';
import '../../../../assets_helper/app_image.dart';
import '../../../../common_widgets/custom_textfeild.dart';
import '../../../../common_widgets/loading_dialogue.dart';
import '../../../../helpers/all_routes.dart';
import '../../../../helpers/navigation_service.dart';
import '../../../../helpers/toast.dart';
import '../../../../networks/api_acess.dart';
import '../../pending_info/model/specialization_data_model.dart';
import '../../pending_info/presentation/add_video_screen.dart';
import '../model_data/get_medical_info.dart';

typedef SpecializationItem = Data;

class MediInfoEditScreen extends StatefulWidget {
  const MediInfoEditScreen({super.key});

  @override
  State<MediInfoEditScreen> createState() => _MediInfoEditScreenState();
}

class _MediInfoEditScreenState extends State<MediInfoEditScreen> {
  XFile? _selectedVideo;
  String? _thumbnailPath;
  String? _videoName;
  String? _videoDuration;
  bool isLoading = false;

  TextEditingController crmController = TextEditingController();
  TextEditingController ufController = TextEditingController();
  TextEditingController specialityController = TextEditingController();

  List<SpecializationItem> _selectedSpecializations = [];
  List<int> _selectedSpecializationIds = []; // This is List<int>

  @override
  void initState() {
    getMedicalInfoRxObj.getMedicalInfo();
    getSpecializationDataApiRxObj.getSpecializationData();
    super.initState();
  }

  void _openVideoBottomSheet() async {
    final result = await showModalBottomSheet<Map<String, dynamic>>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => const VideoBottomsheet(),
    );

    if (result != null && result['video'] != null) {
      setState(() {
        _selectedVideo = result['video'] is File
            ? XFile((result['video'] as File).path)
            : result['video'] as XFile;
        _thumbnailPath = result['thumbnail'] as String?;
        _videoName = result['name'] as String?;
        _videoDuration = result['duration'] as String?;
      });
    }
  }

  void _openSpecializationBottomSheet(List<SpecializationItem> allSpecializations) async {
    List<SpecializationItem> tempSelectedSpecializations = List.from(_selectedSpecializations);

    final List<SpecializationItem>? result = await showModalBottomSheet<List<SpecializationItem>>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20.r),
          topRight: Radius.circular(20.r),
        ),
      ),
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (BuildContext context, StateSetter setModalState) {
            return Container(
              height: MediaQuery.of(context).size.height * 0.7,
              padding: EdgeInsets.all(16.r),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Select Specializations",
                    style: TextFontStyle.urbanist10W600.copyWith(fontSize: 18.sp, color: AppColor.c000000),
                  ),
                  UIHelper.verticalSpace(16.h),
                  Expanded(
                    child: ListView.builder(
                      itemCount: allSpecializations.length,
                      itemBuilder: (context, index) {
                        final specialization = allSpecializations[index];
                        final bool isSelected = tempSelectedSpecializations.any((s) => s.id == specialization.id);

                        return CheckboxListTile(
                          title: Text(specialization.name ?? "Unnamed Specialization"),
                          value: isSelected,
                          onChanged: (bool? value) {
                            setModalState(() {
                              if (value == true) {
                                if (specialization.id != null) {
                                  tempSelectedSpecializations.add(specialization);
                                }
                              } else {
                                tempSelectedSpecializations.removeWhere((s) => s.id == specialization.id);
                              }
                            });
                          },
                          controlAffinity: ListTileControlAffinity.leading,
                          activeColor: Colors.green,
                        );
                      },
                    ),
                  ),
                  UIHelper.verticalSpace(16.h),
                  AuthButton(
                    text: "Done",
                    onTap: () {
                      Navigator.pop(context, tempSelectedSpecializations);
                    },
                  ),
                  UIHelper.verticalSpace(10.h),
                ],
              ),
            );
          },
        );
      },
    );

    if (result != null) {
      setState(() {
        _selectedSpecializations = result;
        _selectedSpecializationIds = _selectedSpecializations
            .map((s) => s.id!)
            .toList();
        specialityController.text = _selectedSpecializations
            .map((s) => s.name ?? "N/A")
            .join(', ');
        if (specialityController.text.isEmpty) {
          specialityController.text = "Select Speciality";
        }
      });
    }
  }

  @override
  void dispose() {
    crmController.dispose();
    ufController.dispose();
    specialityController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.cf7f7f7,
      body: SafeArea(
        child: SingleChildScrollView(
          child: StreamBuilder<MedicalInfoModel>(
            stream: getMedicalInfoRxObj.dataFetcher,
            builder: (context, medicalInfoSnapshot) {
              if (medicalInfoSnapshot.connectionState == ConnectionState.waiting && !medicalInfoSnapshot.hasData) {
                return SizedBox(
                  height: MediaQuery.of(context).size.height - (Scaffold.of(context).appBarMaxHeight ?? 0),
                  child: Center(
                    child: LoadingDialog(
                      loadText: "Loading....",
                      bgColor: Colors.transparent,
                    ),
                  ),
                );
              } else if (medicalInfoSnapshot.hasError) {
                return Center(child: Text("Error fetching medical info: ${medicalInfoSnapshot.error}"));
              } else if (!medicalInfoSnapshot.hasData || medicalInfoSnapshot.data?.data == null) {
                return const Center(child: Text("No Medical Data found."));
              }

              final medicalData = medicalInfoSnapshot.data?.data?.medicalInformation;
              crmController.text = medicalData?.crm?.toString() ?? "";
              ufController.text = medicalData?.uf?.toString() ?? "";

              if (_selectedSpecializations.isEmpty && (medicalData?.specializations != null && medicalData!.specializations!.isNotEmpty)) {
                if (medicalData.specializations is List) {
                  List<dynamic> currentSpecsFromServer = medicalData.specializations!;
                  if (currentSpecsFromServer.isNotEmpty) {
                    if (currentSpecsFromServer.first is String) {
                      specialityController.text = (currentSpecsFromServer as List<String>).join(', ');
                    } else if (currentSpecsFromServer.first is Map) {
                      try {
                        specialityController.text = currentSpecsFromServer
                            .map((s) => (s as Map)['name']?.toString() ?? '')
                            .where((name) => name.isNotEmpty)
                            .join(', ');
                      } catch (e) {
                        specialityController.text = "Error parsing current specialities";
                      }
                    } else {
                      specialityController.text = currentSpecsFromServer.join(', ');
                    }
                  } else {
                    specialityController.text = "Select Speciality";
                  }
                } else if (medicalData.specializations != null) {
                  specialityController.text = medicalData.specializations.toString();
                } else {
                  specialityController.text = "Select Speciality";
                }

                if (specialityController.text.isEmpty || specialityController.text == "[]") {
                  specialityController.text = "Select Speciality";
                }
              } else if (_selectedSpecializations.isNotEmpty) {
                // User has already interacted
              } else {
                specialityController.text = "Select Speciality";
              }

              return Column(
                children: [
                  UIHelper.verticalSpace(17.h),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            GestureDetector(
                              onTap: () {
                                NavigationService.goBack();
                              },
                              child: SvgPicture.asset(
                                AppIcons.appBarArrow,
                                height: 24.h,
                                width: 24.w,
                              ),
                            ),
                            UIHelper.horizontalSpace(12.w),
                            Text(
                              "Medical Information",
                              style: TextFontStyle.urbanist10W600.copyWith(
                                fontSize: 16,
                                color: AppColor.c000000,
                              ),
                            )
                          ],
                        ),
                      ],
                    ),
                  ),
                  UIHelper.verticalSpace(36.h),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Text(
                      "If you change any information here, your account will return to pending and awaiting verification",
                      style: TextFontStyle.urbanist10W400.copyWith(
                        fontSize: 14,
                        color: AppColor.c000000,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  UIHelper.verticalSpace(18.h),
                  Container(
                    width: double.infinity,
                    color: AppColor.cFFFFFF,
                    padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Medical Record Number",
                          style: TextFontStyle.urbanist10W600.copyWith(fontSize: 14, color: AppColor.c000000),
                        ),
                        UIHelper.verticalSpace(8.h),
                        Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text("CRM", style: TextFontStyle.urbanist10W400.copyWith(fontSize: 12.sp, color: AppColor.c798090)),
                                  UIHelper.verticalSpace(8.h),
                                  CustomTextField(
                                    controller: crmController,
                                    read: true,
                                    hintText: "N/A",
                                    fieldColor: Colors.transparent,
                                    radius: 4.0,
                                    borderColor: Color(0xffebebeb),
                                    height: 45.h,
                                  ),
                                ],
                              ),
                            ),
                            UIHelper.horizontalSpace(11.w),
                            SizedBox(
                              width: 79.w,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text("UF", style: TextFontStyle.urbanist10W400.copyWith(fontSize: 12.sp, color: AppColor.c798090)),
                                  UIHelper.verticalSpace(8.h),
                                  CustomTextField(
                                    controller: ufController,
                                    read: true,
                                    hintText: "N/A",
                                    fieldColor: Colors.transparent,
                                    radius: 4.0,
                                    borderColor: Color(0xffebebeb),
                                    height: 45.h,
                                  ),
                                ],
                              ),
                            )
                          ],
                        ),
                      ],
                    ),
                  ),
                  UIHelper.verticalSpace(24.h),
                  Container(
                    width: double.infinity,
                    color: AppColor.cFFFFFF,
                    padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Speciality",
                          style: TextFontStyle.urbanist10W600.copyWith(fontSize: 14, color: AppColor.c000000),
                        ),
                        UIHelper.verticalSpace(8.h),
                        StreamBuilder<SpecializationDataModel>(
                          stream: getSpecializationDataApiRxObj.dataFetcher,
                          builder: (context, specializationSnapshot) {
                            if (!specializationSnapshot.hasData || specializationSnapshot.data?.data == null) {
                              return CustomTextField(
                                controller: specialityController,
                                read: true,
                                hintText: "Loading specialities...",
                                fieldColor: Colors.transparent,
                                radius: 4.0,
                                borderColor: Color(0xffebebeb),
                                height: 45.h,
                                onTap: () {
                                  ToastUtil.showShortToast("Specializations are loading, please wait.");
                                },
                              );
                            }

                            final allSpecializationsFromApi = specializationSnapshot.data!.data!;

                            if (_selectedSpecializations.isEmpty && (medicalData?.specializations != null && medicalData!.specializations!.isNotEmpty)) {
                              List<SpecializationItem> initialSelections = [];
                              if (medicalData.specializations is List) {
                                List<dynamic> currentSpecsFromServer = medicalData.specializations!;
                                for (var specDataFromServer in currentSpecsFromServer) {
                                  SpecializationItem? matchedItem;
                                  if (specDataFromServer is String) {
                                    matchedItem = allSpecializationsFromApi.firstWhereOrNull((apiItem) => apiItem.name == specDataFromServer && apiItem.id != null);
                                  } else if (specDataFromServer is int) {
                                    matchedItem = allSpecializationsFromApi.firstWhereOrNull((apiItem) => apiItem.id == specDataFromServer);
                                  } else if (specDataFromServer is Map) {
                                    int? serverId = specDataFromServer['id'] as int?;
                                    String? serverName = specDataFromServer['name'] as String?;
                                    if (serverId != null) {
                                      matchedItem = allSpecializationsFromApi.firstWhereOrNull((apiItem) => apiItem.id == serverId);
                                    } else if (serverName != null) {
                                      matchedItem = allSpecializationsFromApi.firstWhereOrNull((apiItem) => apiItem.name == serverName && apiItem.id != null);
                                    }
                                  }
                                  if (matchedItem != null) {
                                    initialSelections.add(matchedItem);
                                  }
                                }
                              }
                              if (initialSelections.isNotEmpty) {
                                _selectedSpecializations = List.from(initialSelections);
                                _selectedSpecializationIds = _selectedSpecializations.map((s) => s.id!).toList();
                                specialityController.text = _selectedSpecializations.map((s) => s.name ?? "N/A").join(', ');
                                if (specialityController.text.isEmpty) {
                                  specialityController.text = "Select Speciality";
                                }
                              }
                            }

                            return CustomTextField(
                              controller: specialityController,
                              read: true,
                              hintText: "Select Speciality",
                              fieldColor: Colors.transparent,
                              radius: 4.0,
                              borderColor: Color(0xffebebeb),
                              height: 45.h,
                              leftIcon: AppIcons.appBarArrow, // Changed from suffixIconAsset
                              onTap: () {
                                _openSpecializationBottomSheet(allSpecializationsFromApi);
                              },
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                  UIHelper.verticalSpace(24.h),
                  Container(
                    width: double.infinity,
                    color: AppColor.cFFFFFF,
                    padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Presentation Video",
                          style: TextFontStyle.urbanist10W600.copyWith(fontSize: 14, color: AppColor.c000000),
                        ),
                        UIHelper.verticalSpace(8.h),
                        Container(
                          width: double.infinity,
                          height: 87.h,
                          decoration: BoxDecoration(
                            color: Colors.transparent,
                            border: Border.all(width: 1, color: Color(0xffcccccc)),
                          ),
                          padding: EdgeInsets.all(16.r),
                          child: Row(
                            children: [
                              _thumbnailPath == null || _thumbnailPath!.isEmpty
                                  ? Image.asset(
                                AppImages.videoIcon,
                                height: double.infinity,
                                width: 61.w,
                                fit: BoxFit.cover,
                              )
                                  : Image.file(
                                File(_thumbnailPath!),
                                height: double.infinity,
                                width: 61.w,
                                fit: BoxFit.cover,
                              ),
                              UIHelper.horizontalSpace(12.w),
                              Expanded(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      _videoName == null || _videoName!.isEmpty ? "My Presentation Video" : _videoName!,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextFontStyle.urbanist10W600.copyWith(fontSize: 12.sp, color: AppColor.c000000),
                                    ),
                                    Text(
                                      _videoDuration == null || _videoDuration!.isEmpty ? "0:00" : _videoDuration!,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextFontStyle.urbanist10W400.copyWith(fontSize: 12.sp, color: AppColor.c000000),
                                    ),
                                  ],
                                ),
                              )
                            ],
                          ),
                        ),
                        UIHelper.verticalSpace(32.h),
                        GestureDetector(
                          onTap: _openVideoBottomSheet,
                          child: Image.asset(
                            AppImages.CTA,
                            height: 44.h,
                            width: double.infinity,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ],
                    ),
                  ),
                  UIHelper.verticalSpace(24.h),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: AuthButton(
                      text: "Save Changes",
                      onTap: () async {
                        if (isLoading) return;

                        setState(() {
                          isLoading = true;
                        });

                        if(isLoading == true) { showDialog(
                          context: context,
                          barrierDismissible: false,
                          builder: (_) => const LoadingDialog(
                            loadText: "Uploading...",
                          ),
                        );
                        }

                        print(crmController.text.toString());
                        print(ufController.text.toString());
                        print(_selectedSpecializationIds.toString());
                        print(_selectedVideo?.path.toString());



                        List<int> specializationParamForApi = _selectedSpecializationIds;



                        XFile? videoFileForApi = _selectedVideo;

                        bool success = await editMedicalApiRxObj.editMedical(
                          crm: crmController.text,
                          uf: ufController.text,
                          specialization: specializationParamForApi,
                          video_path: videoFileForApi,
                        );

                        Navigator.of(context, rootNavigator: true).pop();

                        if (success) {
                          ToastUtil.showLongToast("Medical information updated successfully!");
                          NavigationService.navigateToReplacement(Routes.medicalInformationScreen);
                          getMedicalInfoRxObj.getMedicalInfo();
                        } else {
                          ToastUtil.showLongToast("Failed to update. Please try again.");
                        }
                        setState(() {
                          isLoading = false;
                        });

                      },
                    ),
                  ),
                  UIHelper.verticalSpace(30.h),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

extension IterableExtensions<E> on Iterable<E> {
  E? firstWhereOrNull(bool Function(E element) test) {
    for (E element in this) {
      if (test(element)) return element;
    }
    return null;
  }
}
