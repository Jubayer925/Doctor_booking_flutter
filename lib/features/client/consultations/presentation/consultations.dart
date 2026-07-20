import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:weslley_brito/assets_helper/app_colors.dart';
import 'package:weslley_brito/assets_helper/app_fonts.dart';
import 'package:weslley_brito/assets_helper/app_image.dart';
import 'package:weslley_brito/features/client/consultations/presentation/closed.dart';
import 'package:weslley_brito/features/client/consultations/presentation/ongoing.dart';
import 'package:weslley_brito/helpers/ui_helpers.dart';

class Consultations extends StatefulWidget {
  const Consultations({super.key});

  @override
  State<Consultations> createState() => _ConsultationsState();
}

class _ConsultationsState extends State<Consultations> {

  var selected = 'ongoing';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.cf7f7f7,
      body: Column(
        children: [

          Stack(
            children: [
              Image.asset(AppImages.consultationAppbar, height: 170.h, width: double.infinity, fit: BoxFit.cover,),
              Positioned(
                bottom: 28, left: 24, right: 24,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Your Consultations", style: TextFontStyle.urbanist10W600.copyWith(fontSize: 16, color: AppColor.cFFFFFF)),
                  UIHelper.verticalSpace(8.h),
                  Text("Manage your consultations and appointments", style: TextFontStyle.urbanist10W400.copyWith(fontSize: 14, color: AppColor.cFFFFFF))
                ],
              ),
              )
            ],
          ),

          UIHelper.verticalSpace(25.h),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Container(
              height: 46.h,
              width: double.infinity,
              color: Color(0xfff0eef8),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 7),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                   children: [
                     Expanded(child: Container(
                       child: selected == "ongoing"?
                       Image.asset(AppImages.ongoing,height: 32, )
                           : GestureDetector(
                         onTap: () {
                           setState(() {
                             selected = "ongoing";
                           });
                         },
                             child: Container(
                                 height: 46.h,
                             color: Colors.transparent,
                             width: double.infinity,
                             child: Center(child: Text("Ongoing", style: TextFontStyle.urbanist10W500.copyWith(fontSize: 14, color: AppColor.c9735FE),))),
                           )
                     )),
                     Expanded(child: GestureDetector(
                       onTap: () {
                         setState(() {
                           selected = "closed";
                         });
                       },
                       child: Container(
                         color:Colors.transparent,
                           child: Center(
                             child: selected == "closed"?
                             Image.asset(AppImages.closed,height: 32, )
                                 : Text("Closed", style: TextFontStyle.urbanist10W500.copyWith(fontSize: 14, color: AppColor.c9735FE),),
                           )
                       ),
                     ))
                   ],
                ),
              ),
            ),
          ),
          
          UIHelper.verticalSpace(32.h),
          Expanded(child: selected == "ongoing" ? Ongoing() : Closed())
        ],
      ),
    );
  }
}
