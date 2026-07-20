import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:weslley_brito/assets_helper/app_colors.dart';
import 'package:weslley_brito/assets_helper/app_fonts.dart';
import 'package:weslley_brito/assets_helper/app_image.dart';
import '../../../../assets_helper/app_icons.dart';
import '../../../../helpers/navigation_service.dart';
import '../../../../helpers/ui_helpers.dart';
import '../../../doctor/doctor_chat/widget/chat.dart';


class ClientMessageScreen extends StatefulWidget {
  final dynamic id;
  final dynamic image;
  final dynamic rating;
  final dynamic crm;
  final dynamic name;
  final bool isClosed;
  const ClientMessageScreen({super.key, required this.id,required this.image,required this.rating,required this.crm,required this.name, required this.isClosed});

  @override
  State<ClientMessageScreen> createState() => _ClientMessageScreenState();
}

class _ClientMessageScreenState extends State<ClientMessageScreen> {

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
                            widget.crm.toString(),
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

          MainChatWidget(
            consultantId: widget.id.toString(),
            isClosed: widget.isClosed,
            otherImage: widget.image.toString(),
            otherName: widget.name.toString(),
          )

        ],
      )),
    );
  }
}
