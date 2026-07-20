import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:weslley_brito/assets_helper/app_colors.dart';
import 'package:weslley_brito/common_widgets/auth_button.dart';
import 'package:weslley_brito/common_widgets/custom_appbar.dart';
import 'package:weslley_brito/helpers/all_routes.dart';
import 'package:weslley_brito/helpers/navigation_service.dart';
import 'package:weslley_brito/helpers/ui_helpers.dart';
import '../../../../assets_helper/app_fonts.dart';
import '../../../../helpers/toast.dart';

class PainLevelScreen extends StatefulWidget {
  final dynamic id;
  final bool mainAccount;
  const PainLevelScreen({super.key, this.id, required this.mainAccount});

  @override
  State<PainLevelScreen> createState() => _PainLevelScreenState();
}

class _PainLevelScreenState extends State<PainLevelScreen> {
  double level = 1;
  TextEditingController _descriptionController = TextEditingController();

  @override
  void initState() {
    // TODO: implement initState
    print(widget.id.toString());
    print(widget.mainAccount.toString());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: AppColor.cf7f7f7,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              UIHelper.verticalSpace(17.h),
              CustomAppbar(title: ""),
              UIHelper.verticalSpace(12.h),
              Text(
                "What’s going on. Enter your complain or doubt",
                maxLines: 2,
                style: TextFontStyle.urbanist10W500.copyWith(
                  fontSize: 20,
                  color: AppColor.c000000,
                ),
              ),
              UIHelper.verticalSpace(12.h),
              Container(
                height: 120.h,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(6),
                  border: Border.all(
                    color: const Color(0xFFE0E0E0),
                    width: 2,
                  ),
                ),
                alignment: Alignment.topLeft,
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                child: TextField(
                  controller: _descriptionController,
                  maxLines: null,
                  expands: true,
                  style: TextStyle(fontSize: 14.sp, color: Colors.black),
                  decoration: InputDecoration(
                    hintText: "Give a Detailed summary on what is going on.",
                    hintStyle: TextFontStyle.urbanist10W400.copyWith(
                      fontSize: 12,
                      color: const Color(0xff798090),
                    ),
                    border: InputBorder.none,
                    isCollapsed: true,
                  ),
                ),
              ),
              UIHelper.verticalSpace(12.h),
              Text(
                "How much pain are you in?",
                style: TextFontStyle.urbanist10W500.copyWith(
                  fontSize: 16,
                  color: AppColor.c000000,
                ),
              ),
              UIHelper.verticalSpace(16.h),
              Builder(
                builder: (context) {
                  List<Color> gradientColors = [
                    const Color(0xFFFFAD22),
                    const Color(0xFFFF5B00),
                  ];

                  return Column(
                    children: [
                      SizedBox(height: 13.h),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: List.generate(5, (index) {
                          double t = index / 4;
                          Color color = Color.lerp(
                            gradientColors[0],
                            gradientColors[1],
                            t,
                          )!;
                          return Text(
                            '${index + 1}',
                            style: TextStyle(
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w600,
                              color: color,
                            ),
                          );
                        }),
                      ),
                      SizedBox(height: 8.h),
                      LayoutBuilder(
                        builder: (context, constraints) {
                          double fullWidth = constraints.maxWidth;
                          final sliderKey = GlobalKey();

                          return GestureDetector(
                            behavior: HitTestBehavior.translucent,
                            onPanDown: (details) {
                              _updateLevel(
                                  details.globalPosition, sliderKey, fullWidth);
                            },
                            onPanUpdate: (details) {
                              _updateLevel(
                                  details.globalPosition, sliderKey, fullWidth);
                            },
                            child: SizedBox(
                              key: sliderKey,
                              height: 16.h,
                              child: Stack(
                                alignment: Alignment.centerLeft,
                                clipBehavior: Clip.none,
                                children: [
                                  Positioned(
                                    left: 0,
                                    right: 0,
                                    top: 5.h,
                                    child: Container(
                                      height: 6.h,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(3),
                                        gradient: LinearGradient(
                                          colors: gradientColors,
                                        ),
                                      ),
                                    ),
                                  ),
                                  Positioned(
                                    left: (level - 1) * (fullWidth / 4) - 8,
                                    top: 0,
                                    child: Container(
                                      height: 16.h,
                                      width: 16.h,
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: Colors.white,
                                        border: Border.all(
                                          color: Colors.black,
                                          width: 1.5,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ],
                  );
                },
              ),
              UIHelper.verticalSpace(13.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "No pain",
                    style: TextFontStyle.urbanist10W400.copyWith(
                      fontSize: 12,
                      color: Color(0xff798090),
                    ),
                  ),
                  Text(
                    "Extreme pain",
                    style: TextFontStyle.urbanist10W400.copyWith(
                      fontSize: 12,
                      color: Color(0xff798090),
                    ),
                  ),
                ],
              ),
              Expanded(child: SizedBox()),
              AuthButton(
                text: "Confirm",
                onTap: () {

                  if(_descriptionController.text.isEmpty) {
                    ToastUtil.showLongToast("Please enter a Details");
                    return;
                  }

                  print(_descriptionController.text);

                  //NavigationService.navigateTo(Routes.searchConsultantScreen);
                  NavigationService.navigateToWithArgs(
                      Routes.searchConsultantScreen, {
                    "mainAccount": widget.mainAccount,
                    "patientId": widget.id,
                    "painLabel": level,
                    "complaint": _descriptionController.text,
                  });
                },
                isButton: true,
              ),
              UIHelper.verticalSpace(40.h)
            ],
          ),
        ),
      ),
    );
  }

  void _updateLevel(Offset globalPosition, GlobalKey key, double fullWidth) {
    final box = key.currentContext?.findRenderObject() as RenderBox?;
    if (box == null) return;
    final local = box.globalToLocal(globalPosition);

    double dx = local.dx.clamp(0, fullWidth);
    double unitWidth = fullWidth / 5;

    int newLevel = (dx / unitWidth).ceil().clamp(1, 5);

    if (newLevel.toDouble() != level) {
      setState(() {
        level = newLevel.toDouble();
      });
      print("Selected level: $newLevel");
    }
  }
}
