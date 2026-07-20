import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:weslley_brito/assets_helper/app_colors.dart';
import 'package:weslley_brito/assets_helper/app_image.dart';
import 'package:weslley_brito/constants/app_constants.dart';
import 'package:weslley_brito/helpers/di.dart';
import 'package:weslley_brito/helpers/ui_helpers.dart';
import '../../../../assets_helper/app_fonts.dart';
import '../../../../helpers/all_routes.dart';
import '../../../../helpers/navigation_service.dart';
import '../../../../networks/api_acess.dart';
import '../../../doctor/pending_info/model/specialization_data_model.dart';

class SearchConsultantScreen extends StatefulWidget {
  final dynamic patientId;
  final bool mainAccount;
  final dynamic painLabel;
  final dynamic complaint;

  const SearchConsultantScreen({
    super.key,
    this.patientId,
    required this.mainAccount,
    this.painLabel,
    this.complaint,
  });

  @override
  State<SearchConsultantScreen> createState() => _SearchConsultantScreenState();
}

class _SearchConsultantScreenState extends State<SearchConsultantScreen> {
  final TextEditingController _searchController = TextEditingController();
  List<Data> originalList = [];
  List<Data> filteredList = [];

  @override
  void initState() {
    super.initState();
    getSpecializationDataApiRxObj.getSpecializationData();
    _searchController.addListener(_onSearchChanged);

    print("pain level is ${widget.painLabel}");
    print("patient id is ${widget.patientId}");
    print("is main account?  ${widget.mainAccount}");
  }

  void _onSearchChanged() {
    final query = _searchController.text.toLowerCase();
    setState(() {
      if (query.isEmpty) {
        filteredList = List.from(originalList);
      } else {
        filteredList = originalList
            .where((item) => item.name?.toLowerCase().contains(query) ?? false)
            .toList();
      }
    });
  }
  bool clearAll = false;
  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    final recent = appData.read(kKeyRecentSection);

    return Scaffold(
      backgroundColor: AppColor.cf7f7f7,
      body: Column(
        children: [
          /// ================= search and appbar ======================= ///
          Stack(
            children: [
              Image.asset(
                AppImages.searchAppBar,
                height: 157.h,
                width: double.infinity,
                fit: BoxFit.fill,
              ),
              Positioned(
                bottom: 24,
                left: 24,
                right: 24,
                child: Container(
                  height: 44.h,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: const Color(0xFFF2E5FF),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Row(
                    children: [
                      const Icon(Icons.search, color: Colors.grey),
                      const SizedBox(width: 8),
                      Expanded(
                        child: TextField(
                          controller: _searchController,
                          decoration: const InputDecoration(
                            hintText: 'Search for any specialist',
                            border: InputBorder.none,
                            isCollapsed: true,
                          ),
                          style: const TextStyle(fontSize: 14),
                        ),
                      ),
                    ],
                  ),
                ),
              )
            ],
          ),

          /// ========================== recent section ================= ///
          UIHelper.verticalSpace(17.h),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    /// Recent Section
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Recent Section",
                          style: TextFontStyle.urbanist10W500.copyWith(
                            fontSize: 12.sp,
                            color: AppColor.c000000,
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            setState(() {
                              clearAll = true;
                            });
                          },
                          child: Text(
                            "Clear All",
                            style: TextFontStyle.urbanist10W400.copyWith(
                              fontSize: 12.sp,
                              color: AppColor.c000000,
                            ),
                          ),
                        ),
                      ],
                    ),
                    UIHelper.verticalSpace(12.h),

                    /// Recent listview
                    if (recent != null && recent.toString().isNotEmpty && clearAll == false)
                      SizedBox(
                        height: 60.h,
                        child: GestureDetector(
                          onTap: () {
                            NavigationService.navigateToWithArgs(
                              Routes.payConsultationScreen,
                              {
                                "mainAccount": widget.mainAccount,
                                "patientId": widget.patientId,
                                "painLabel": widget.painLabel,
                                "amount": appData.read(kKeySpecializationPrice.toString()),
                                "specializedId": appData.read(kKeySpecializationId.toString()),
                                "complaint": widget.complaint,
                              },
                            );
                          },
                          child: Column(
                            children: [
                              Image.asset(
                                AppImages.recent1,
                                height: 32.w,
                                width: 32.w,
                              ),
                              UIHelper.verticalSpace(8.h),
                              Text(
                                recent.toString(),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: TextFontStyle.urbanist10W400.copyWith(
                                  fontSize: 10.sp,
                                  color: const Color(0xff2C2D35),
                                ),
                              ),
                            ],
                          ),
                        ),
                      )
                    else
                      const SizedBox(),
                    UIHelper.verticalSpace(10.h),
                    Text(
                      "You can search by specialty",
                      style: TextFontStyle.urbanist10W500.copyWith(
                        fontSize: 12.sp,
                        color: const Color(0xff2C2D35),
                      ),
                    ),
                    UIHelper.verticalSpace(12.h),

                    /// ========================== categories gridview ==================== ///
                    StreamBuilder<SpecializationDataModel>(
                      stream: getSpecializationDataApiRxObj.dataFetcher,
                      builder: (context, snapshot) {
                        if (snapshot.connectionState ==
                            ConnectionState.waiting) {
                          return const Center(
                              child: CircularProgressIndicator());
                        }

                        if (snapshot.hasError) {
                          return Center(
                              child: Text('Error: ${snapshot.error}'));
                        }

                        if (!snapshot.hasData || snapshot.data?.data == null) {
                          return const Center(
                              child: Text('No specialization data.'));
                        }

                        // Populate lists only once after fetching
                        if (originalList.isEmpty) {
                          originalList = snapshot.data!.data!;
                          filteredList = List.from(originalList);
                        }

                        return GridView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          padding: EdgeInsets.zero,
                          itemCount: filteredList.length,
                          gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            mainAxisSpacing: 16,
                            crossAxisSpacing: 16,
                            childAspectRatio: 3,
                          ),
                          itemBuilder: (context, index) {
                            final specialization = filteredList[index];
                            return GestureDetector(
                              onTap: () {
                                appData.write(kKeyRecentSection, specialization.name.toString());
                                appData.write(kKeySpecializationId, specialization.id.toString());
                                appData.write(kKeySpecializationPrice, specialization.price.toString());
                                NavigationService.navigateToWithArgs(
                                  Routes.payConsultationScreen,
                                  {
                                    "mainAccount": widget.mainAccount,
                                    "patientId": widget.patientId,
                                    "painLabel": widget.painLabel,
                                    "amount": specialization.price,
                                    "specializedId": specialization.id.toString(),
                                    "complaint": widget.complaint,
                                  },
                                );
                              },
                              child: Container(
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                padding: const EdgeInsets.all(8),
                                child: Row(
                                  children: [
                                    Container(
                                      height: 24.h,
                                      width: 24.w,
                                      decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(2),
                                          color: Color(0xfff3effe),
                                          border: Border.all(width: 0.5, color: Color(0xff8D13FE))
                                      ),
                                      child: Center(
                                        child: Image.asset(AppImages.specialistLogo, height: 16.h, width: 16.w,),
                                      ),
                                    ),
                                    SizedBox(width: 8.w),
                                    Expanded(
                                      child: Text(
                                        specialization.name ?? "",
                                        maxLines: 2,
                                        style: TextFontStyle.urbanist10W400.copyWith(
                                          fontSize: 12.sp,
                                          color: const Color(0xff2C2D35),
                                        ),
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
