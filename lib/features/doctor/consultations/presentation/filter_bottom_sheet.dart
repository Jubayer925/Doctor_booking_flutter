// filter_modal.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:weslley_brito/assets_helper/app_colors.dart';
import 'package:weslley_brito/assets_helper/app_fonts.dart';
import 'package:weslley_brito/helpers/ui_helpers.dart';
import 'package:weslley_brito/networks/api_acess.dart';
import 'package:weslley_brito/common_widgets/auth_button.dart';
import 'package:weslley_brito/features/doctor/pending_info/model/specialization_data_model.dart';

// Your existing FilterModal class code goes here
class FilterModal extends StatefulWidget {
  final String? selectedSpecialization;
  final String? selectedPriceRange;

  const FilterModal({
    super.key,
    required this.selectedSpecialization,
    required this.selectedPriceRange,
  });

  @override
  State<FilterModal> createState() => _FilterModalState();
}

class _FilterModalState extends State<FilterModal> {
  late String selectedPriceRange;
  String? selectedSpecialization;

  @override
  void initState() {
    super.initState();
    selectedPriceRange = widget.selectedPriceRange ?? "all";
    selectedSpecialization = widget.selectedSpecialization;
    getSpecializationDataApiRxObj.getSpecializationData();
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<SpecializationDataModel>(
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

        final specializations = snapshot.data!.data!;
        final dropdownItems = specializations.map((spec) {
          return DropdownMenuItem<String>(
            value: spec.name,
            child: Text(
              spec.name ?? "",
              overflow: TextOverflow.ellipsis,
              maxLines: 1,
            ),
          );
        }).toList();

        dropdownItems.insert(0, const DropdownMenuItem(value: 'All', child: Text('All')));

        return Container(
          height: 440.h,
          width: double.infinity,
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                Container(
                  width: 40,
                  height: 4,
                  margin: const EdgeInsets.only(bottom: 16),
                  decoration: BoxDecoration(
                    color: Colors.grey[400],
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                Text('Filter Patients', style: const TextStyle(fontSize: 14)),
                UIHelper.verticalSpace(15.h),
                Container(height: 1, color: const Color(0xffE7E7E7)),
                UIHelper.verticalSpace(15.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Text(
                      "Specialization",
                      style: TextFontStyle.urbanist10W500.copyWith(
                        fontSize: 14.sp,
                        color: AppColor.c000000,
                      ),
                    ),
                  ],
                ),
                UIHelper.verticalSpace(15.h),
                SizedBox(
                  height: 44.h,
                  child: DropdownButtonFormField<String>(
                    decoration: InputDecoration(
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      contentPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
                      isDense: true,
                    ),
                    initialValue: selectedSpecialization,
                    hint: const Text("Select specialization"),
                    items: dropdownItems,
                    onChanged: (value) {
                      setState(() {
                        selectedSpecialization = value;
                      });
                    },
                    isExpanded: true,
                  ),
                ),
                UIHelper.verticalSpace(15.h),
                Container(height: 1, color: const Color(0xffE7E7E7)),
                UIHelper.verticalSpace(15.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Text(
                      "Price (R\$)",
                      style: TextFontStyle.urbanist10W500.copyWith(
                        fontSize: 14.sp,
                        color: AppColor.c000000,
                      ),
                    ),
                  ],
                ),
                UIHelper.verticalSpace(15.h),
                Row(
                  children: [
                    Expanded(child: _buildPriceOption("all", "All")),
                    UIHelper.horizontalSpace(8.w),
                    Expanded(child: _buildPriceOption("under50", "0-54")),
                  ],
                ),
                UIHelper.verticalSpace(8.h),
                Row(
                  children: [
                    Expanded(child: _buildPriceOption("under100", "55-104")),
                    UIHelper.horizontalSpace(8.w),
                    Expanded(child: _buildPriceOption("plus100", ">105")),
                  ],
                ),
                UIHelper.verticalSpace(15.h),
                Container(height: 1, color: const Color(0xffE7E7E7)),
                UIHelper.verticalSpace(20.h),
                AuthButton(
                  text: "Confirm",
                  onTap: () {
                    Navigator.pop(
                      context,
                      {
                        'specialization': selectedSpecialization,
                        'priceRange': selectedPriceRange,
                      },
                    );
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildPriceOption(String value, String label) {
    final isSelected = selectedPriceRange == value;
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedPriceRange = value;
        });
      },
      child: Container(
        height: 40.h,
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xfff3effe) : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            width: 1,
            color: isSelected ? const Color(0xffa037fe) : AppColor.cE8E8E8,
          ),
        ),
        child: Center(
          child: Text(
            label,
            style: TextFontStyle.urbanist10W400.copyWith(
              fontSize: 14.sp,
              color: AppColor.c757575,
            ),
          ),
        ),
      ),
    );
  }
}