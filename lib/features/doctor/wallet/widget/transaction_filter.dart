import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../assets_helper/app_colors.dart';
import '../../../../assets_helper/app_fonts.dart';
import '../../../../common_widgets/auth_button.dart';
import '../../../../helpers/ui_helpers.dart';
import '../../consultations/widget/specialization_dropdown.dart';

class TransactionFilterModal extends StatefulWidget {
  final String selectedStatus;
  final String selectedType;
  final ValueChanged<String> onStatusChanged;
  final ValueChanged<String> onTypeChanged;

  const TransactionFilterModal({
    super.key,
    required this.selectedStatus,
    required this.selectedType,
    required this.onStatusChanged,
    required this.onTypeChanged,
  });

  @override
  State<TransactionFilterModal> createState() => _TransactionFilterModalState();
}

class _TransactionFilterModalState extends State<TransactionFilterModal> {
  late String selectedStatus;
  late String selectedType;

  @override
  void initState() {
    super.initState();
    selectedStatus = widget.selectedStatus;
    selectedType = widget.selectedType;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 600.h,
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
            const Text('Filter Transaction', style: TextStyle(fontSize: 14)),
            UIHelper.verticalSpace(15.h),
            Container(height: 1, color: const Color(0xffE7E7E7)),
            UIHelper.verticalSpace(15.h),

            /// Payment Method Dropdown
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text("Payment Method", style: TextFontStyle.urbanist10W500.copyWith(fontSize: 14.sp, color: AppColor.c000000)),
              ],
            ),
            UIHelper.verticalSpace(15.h),
            SizedBox(
              height: 44.h,
              child: SpecializationDropdown(
                hint: 'Bank',
                items: ['Bank'],
                onChanged: (value) {
                  // Handle payment method selection
                },
              ),
            ),

            UIHelper.verticalSpace(15.h),
            Container(height: 1, color: const Color(0xffE7E7E7)),
            UIHelper.verticalSpace(15.h),

            /// Status Options
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text("Status", style: TextFontStyle.urbanist10W500.copyWith(fontSize: 14.sp, color: AppColor.c000000)),
              ],
            ),
            UIHelper.verticalSpace(15.h),
            Row(
              children: [
                Expanded(child: _buildOption("all", "All", selectedStatus, (val) => setState(() => selectedStatus = val))),
                UIHelper.horizontalSpace(8.w),
                Expanded(child: _buildOption("successful", "Successful", selectedStatus, (val) => setState(() => selectedStatus = val))),
              ],
            ),
            UIHelper.verticalSpace(8.h),
            Row(
              children: [
                Expanded(child: _buildOption("pending", "Pending", selectedStatus, (val) => setState(() => selectedStatus = val))),
                UIHelper.horizontalSpace(8.w),
                Expanded(child: _buildOption("failed", "Failed", selectedStatus, (val) => setState(() => selectedStatus = val))),
              ],
            ),

            UIHelper.verticalSpace(15.h),

            /// Type Options
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text("Type", style: TextFontStyle.urbanist10W500.copyWith(fontSize: 14.sp, color: AppColor.c000000)),
              ],
            ),
            UIHelper.verticalSpace(15.h),
            Row(
              children: [
                Expanded(child: _buildOption("all", "All", selectedType, (val) => setState(() => selectedType = val))),
                UIHelper.horizontalSpace(8.w),
                Expanded(child: _buildOption("withdrawal", "Withdrawal", selectedType, (val) => setState(() => selectedType = val))),
              ],
            ),
            UIHelper.verticalSpace(8.h),
            Row(
              children: [
                Expanded(child: _buildOption("consultation", "Consultation Payment", selectedType, (val) => setState(() => selectedType = val))),
                UIHelper.horizontalSpace(8.w),
                Expanded(child: _buildOption("deposit", "Deposit", selectedType, (val) => setState(() => selectedType = val))),
              ],
            ),

            UIHelper.verticalSpace(20.h),
            AuthButton(
              text: "Apply Filter",
              onTap: () {
                widget.onStatusChanged(selectedStatus);
                widget.onTypeChanged(selectedType);
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOption(String value, String label, String groupValue, ValueChanged<String> onChanged) {
    final isSelected = groupValue == value;
    return GestureDetector(
      onTap: () => onChanged(value),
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
            style: TextFontStyle.urbanist10W400.copyWith(fontSize: 14.sp, color: AppColor.c757575),
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}
