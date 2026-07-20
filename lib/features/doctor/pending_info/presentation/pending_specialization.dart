import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:weslley_brito/assets_helper/app_colors.dart';
import 'package:weslley_brito/assets_helper/app_fonts.dart';
import 'package:weslley_brito/common_widgets/auth_button.dart';
import 'package:weslley_brito/helpers/all_routes.dart';
import 'package:weslley_brito/helpers/navigation_service.dart';
import 'package:weslley_brito/helpers/toast.dart';
import 'package:weslley_brito/helpers/ui_helpers.dart';
import '../../../../networks/api_acess.dart';
import '../model/specialization_data_model.dart';

class PendingSpecialization extends StatefulWidget {
  final dynamic crm;
  final dynamic uf;

  const PendingSpecialization({super.key,
    required this.crm,
    required this.uf
  });

  @override
  State<PendingSpecialization> createState() => _PendingSpecializationState();
}

class _PendingSpecializationState extends State<PendingSpecialization> {
  List<int> selectedSpecializationIds = [];
  List<Data> originalList = [];
  List<Data> filteredList = [];

  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    getSpecializationDataApiRxObj.getSpecializationData();
    _searchController.addListener(_onSearchChanged);
    super.initState();
  }

  void _onSearchChanged() {
    final query = _searchController.text.toLowerCase();
    setState(() {
      filteredList = originalList
          .where((item) => (item.name ?? '').toLowerCase().contains(query))
          .toList();
    });
  }

  void toggleSelection(int id) {
    setState(() {
      if (selectedSpecializationIds.contains(id)) {
        selectedSpecializationIds.remove(id);
      } else {
        selectedSpecializationIds.add(id);
      }
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.cf7f7f7,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          UIHelper.verticalSpace(53.h),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Text(
              "Additional medical record number",
              style: TextFontStyle.urbanist10W500.copyWith(
                  fontSize: 20, color: const Color(0xff071431)),
            ),
          ),
          UIHelper.verticalSpace(8.h),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Text(
              "Select from the list below your medical specialization",
              style: TextFontStyle.urbanist10W400.copyWith(
                  fontSize: 14, color: const Color(0xff798090)),
            ),
          ),
          UIHelper.verticalSpace(5.h),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  UIHelper.verticalSpace(40.h),

                  /// Search bar
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Container(
                      height: 44.h,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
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
                                hintText: 'Search for Specialization',
                                border: InputBorder.none,
                                isCollapsed: true,
                              ),
                              style: const TextStyle(fontSize: 14),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  UIHelper.verticalSpace(29.h),

                  /// Specialization List
                  StreamBuilder<SpecializationDataModel>(
                    stream: getSpecializationDataApiRxObj.dataFetcher,
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return const Center(child: CircularProgressIndicator());
                      }

                      if (snapshot.hasError) {
                        return Center(child: Text('Error: ${snapshot.error}'));
                      }

                      if (!snapshot.hasData || snapshot.data?.data == null) {
                        return const Center(child: Text('No specialization data.'));
                      }

                      // Populate lists only once after fetching
                      if (originalList.isEmpty) {
                        originalList = snapshot.data!.data!;
                        filteredList = originalList;
                      }

                      return Container(
                        width: double.infinity,
                        color: AppColor.cFFFFFF,
                        child: Padding(
                          padding: const EdgeInsets.all(24),
                          child: ListView.builder(
                            padding: EdgeInsets.zero,
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: filteredList.length,
                            itemBuilder: (context, index) {
                              final item = filteredList[index];
                              final id = item.id ?? 0;
                              final name = item.name ?? "";
                              final isSelected =
                              selectedSpecializationIds.contains(id);

                              return InkWell(
                                onTap: () => toggleSelection(id),
                                child: Padding(
                                  padding: const EdgeInsets.only(bottom: 16),
                                  child: Column(
                                    children: [
                                      Row(
                                        children: [
                                          Icon(
                                            isSelected
                                                ? Icons.check_circle_rounded
                                                : Icons.circle_outlined,
                                            size: 18,
                                            color:
                                            isSelected ? Colors.green : Colors.grey,
                                          ),
                                          UIHelper.horizontalSpace(12.w),
                                          Expanded(
                                            child: Text(
                                              name,
                                              maxLines: 2,
                                              style: TextFontStyle.urbanist10W500
                                                  .copyWith(
                                                  fontSize: 12,
                                                  color: const Color(0xff071431)),
                                            ),
                                          ),
                                        ],
                                      ),
                                      UIHelper.verticalSpace(17.h),
                                      Container(
                                        height: 2,
                                        width: double.infinity,
                                        color: const Color(0xffe0e0e0),
                                      )
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      );
                    },
                  ),

                  /// Confirm Button
                  UIHelper.verticalSpace(32.h),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: AuthButton(
                      text: "Confirm",
                      onTap: () {
                        debugPrint("Selected Specialization IDs: $selectedSpecializationIds");

                        if(selectedSpecializationIds.isNotEmpty) {
                          NavigationService.navigateToWithArgs(Routes.pendingFinancialScreen, {
                            "specializations" : selectedSpecializationIds,
                            "uf" : widget.uf,
                            "crm" : widget.crm
                          });
                        } else {
                          ToastUtil.showShortToast("Select one");
                        }

                      },
                    ),
                  ),
                  UIHelper.verticalSpace(54.h),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}