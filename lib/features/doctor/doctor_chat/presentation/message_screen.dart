 import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:weslley_brito/assets_helper/app_colors.dart';
import 'package:weslley_brito/assets_helper/app_fonts.dart';
import 'package:weslley_brito/assets_helper/app_image.dart';
import '../../../../assets_helper/app_icons.dart';
import '../../../../helpers/navigation_service.dart';
import '../../../../helpers/ui_helpers.dart';
import '../widget/actions_tab.dart';
import '../widget/chat.dart';
import '../widget/medi_history.dart';

class DoctorMessageScreen extends StatefulWidget {
  final dynamic id;
  final dynamic image;
  final dynamic rating;
  final dynamic ageLocation;
  final dynamic name;
  const DoctorMessageScreen({super.key, required this.id,required this.image,required this.rating,required this.ageLocation,required this.name});

  @override
  State<DoctorMessageScreen> createState() => _DoctorMessageScreenState();
}

class _DoctorMessageScreenState extends State<DoctorMessageScreen> {

  var selected = 'chat';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.cFFFFFF,
      body: SafeArea(child: Column(
        children: [
          UIHelper.verticalSpace(28.h),

          /// ===================== Appbar ===================== ///
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Row(
              children: [
                GestureDetector(
                    onTap: () {
                      NavigationService.goBack;
                    },
                    child: SvgPicture.asset(AppIcons.appBarArrow, height: 24.h, width: 24.w,)
                ),
                UIHelper.horizontalSpace(12.w),
                ClipOval(
                  child: Image.network(
                    widget.image.toString(),
                    height: 48.h,
                    width: 48.w,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Icon(Icons.person, size: 48),
                  ),
                ),
                UIHelper.horizontalSpace(12.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.name.toString(),
                        style: TextFontStyle.urbanist10W600.copyWith(
                          fontSize: 16,
                          color: AppColor.c000000
                        ),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            widget.ageLocation.toString(),
                            style: TextFontStyle.urbanist10W400.copyWith(
                                fontSize: 12,
                                color: AppColor.c000000
                            ),
                          ),
                          Row(
                            children: [
                              Image.asset(AppImages.star, height: 12.h, width: 12.w,),
                              UIHelper.horizontalSpace(6.w),
                              Text(
                                widget.rating.toString(),
                                style: TextFontStyle.urbanist10W500.copyWith(
                                    fontSize: 12,
                                    color: Color(0xffFF9133)
                                ),
                              ),
                            ],
                          )
                        ],
                      )
                    ],
                  ),
                )
              ],
            ),
          ),
          UIHelper.verticalSpace(16.h),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Container(height: 1, width: double.infinity, color: Color(0xffe7e7e7),),
          ),
          UIHelper.verticalSpace(12.h),

          /// ==================== Tab bar =========================== ///
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Container(
              height: 46.h,
              width: double.infinity,
              color: Color(0xfff0eef8),
              child: Padding(padding: EdgeInsets.symmetric(
                  horizontal: 9, vertical: 7
              ), child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(child: GestureDetector(
                    onTap: () {
                      setState(() {
                        selected = 'chat';
                      });
                    },
                    child: Container(
                      width: double.infinity,
                      height: 32.h,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(6.r),
                        gradient: LinearGradient(
                          begin: Alignment.topCenter, // You can change this
                          end: Alignment.bottomCenter,
                          colors: [
                            selected == "chat"? Color.fromRGBO(179, 151, 252, 1) : Colors.transparent,
                            selected == "chat"? Color.fromRGBO(138, 5, 255, 1) : Colors.transparent,
                          ],
                          stops: [0.0, 1.0],
                        ),
                      ),
                      child: Center(
                        child: Text("Chat", style: TextFontStyle.urbanist10W500.copyWith(
                            fontSize: 12.sp,
                            color: selected == "chat"?AppColor.cFFFFFF : Color(0xff9734FD)
                        ),),
                      ),
                    ),
                  )),
                  Expanded(child: GestureDetector(
                    onTap: () {
                      setState(() {
                        selected = 'medical';
                      });
                    },
                    child: Container(
                      width: double.infinity,
                      height: 32.h,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(6.r),
                        gradient: LinearGradient(
                          begin: Alignment.topCenter, // You can change this
                          end: Alignment.bottomCenter,
                          colors: [
                            selected == "medical"? Color.fromRGBO(179, 151, 252, 1) : Colors.transparent,
                            selected == "medical"? Color.fromRGBO(138, 5, 255, 1) : Colors.transparent,
                          ],
                          stops: [0.0, 1.0],
                        ),
                      ),
                      child: Center(
                        child: Text("Medical History", style: TextFontStyle.urbanist10W500.copyWith(
                            fontSize: 12.sp,
                            color: selected == "medical"?AppColor.cFFFFFF : Color(0xff9734FD)
                        ),),
                      ),
                    ),
                  )),
                  Expanded(child: GestureDetector(
                    onTap: () {
                      setState(() {
                        selected = 'action';
                      });
                    },
                    child: Container(
                      width: double.infinity,
                      height: 32.h,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(6.r),
                        gradient: LinearGradient(
                          begin: Alignment.topCenter, // You can change this
                          end: Alignment.bottomCenter,
                          colors: [
                            selected == "action"? Color.fromRGBO(179, 151, 252, 1) : Colors.transparent,
                            selected == "action"? Color.fromRGBO(138, 5, 255, 1) : Colors.transparent,
                          ],
                          stops: [0.0, 1.0],
                        ),
                      ),
                      child: Center(
                        child: Text("Actions", style: TextFontStyle.urbanist10W500.copyWith(
                            fontSize: 12.sp,
                            color: selected == "action"?AppColor.cFFFFFF : Color(0xff9734FD)
                        ),),
                      ),
                    ),
                  ))
                ],
              ),),
            )
          ),
          UIHelper.verticalSpace(12.h),
          selected == "chat" ?  MainChatWidget(
            consultantId: widget.id.toString(),
            otherName: widget.name.toString(),
            otherImage: widget.image.toString(),
          ) : selected == "medical" ? MediHistory() : ActionTab(consultantId: widget.id.toString(), name: widget.name.toString(), image: widget.image.toString(),)

        ],
      )),
    );
  }
}
