import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:weslley_brito/common_widgets/custom_appbar.dart';
import 'package:weslley_brito/helpers/ui_helpers.dart';
import 'package:weslley_brito/networks/api_acess.dart';

import '../../../../assets_helper/app_fonts.dart';
import '../../../../common_widgets/loading_dialogue.dart';
import '../model_data/get_doctor_coupon.dart';

class CouponCode extends StatefulWidget {
  const CouponCode({super.key});

  @override
  State<CouponCode> createState() => _CouponCodeState();
}

class _CouponCodeState extends State<CouponCode> {
  final DateFormat dateFormatter = DateFormat('yyyy-MM-dd');
  bool isLoading = false;

  @override
  void initState() {
    // TODO: implement initState
    getDoctorCouponRxObj.getDoctorCoupons();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF7F7F7),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Color(0xffDA8661),
        onPressed: () => _showCreateCouponBottomSheet(context),
        child: Icon(Icons.add, color: Colors.white),
      ),
      body: SafeArea(
        child: Column(
          children: [
            UIHelper.verticalSpace(17.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24),
              child: CustomAppbar(title: "Coupon Code"),
            ),
            UIHelper.verticalSpace(30.h),
            Expanded(
              child: StreamBuilder<DoctorCouponModel>(
                  stream: getDoctorCouponRxObj.dataFetcher,
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const Center(child: CircularProgressIndicator());
                    }

                    if (snapshot.hasError) {
                      return Center(child: Text('Error: ${snapshot.error}'));
                    }

                    if (!snapshot.hasData || snapshot.data?.data == null || snapshot.data!.data!.isEmpty) {
                      return const Center(child: Text('No Coupon data available.'));
                    }

                    final data = snapshot.data?.data;

                    return ListView.builder(
                      itemCount: data?.length,
                      itemBuilder: (context, index) {
                        final coupon = data?[index];
                        final isPercentage = coupon!.discountPercentage! > 0;
                        final discountText = isPercentage
                            ? "${coupon.discountPercentage}% OFF"
                            : "\$${coupon.discountAmount} OFF";

                        return Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: Container(
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(12),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black12,
                                  blurRadius: 4,
                                  offset: Offset(0, 2),
                                )
                              ],
                            ),
                            width: double.infinity,
                            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Code + Copy + Actions
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(
                                      child: Text(
                                        "Code: ${coupon.code}",
                                        style: TextFontStyle.urbanist10W600.copyWith(
                                          fontSize: 16,
                                          color: Colors.black,
                                        ),
                                      ),
                                    ),
                                    Row(
                                      children: [
                                        IconButton(
                                          icon: Icon(Icons.delete_outline, color: Colors.red),
                                          onPressed: () async {

                                            setState(() {
                                              isLoading = true;
                                            });

                                            if(isLoading == true) { showDialog(
                                              context: context,
                                              barrierDismissible: false,
                                              builder: (_) => const LoadingDialog(
                                                loadText: "Delete...",
                                              ),
                                            );
                                            }

                                            bool success = await deleteCouponApiRxObj.delCoupon(
                                                id: coupon.id
                                            );

                                            setState(() {
                                              isLoading = false;
                                            });
                                            Navigator.of(context).pop();

                                            if (success) {
                                              getDoctorCouponRxObj.getDoctorCoupons();
                                              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Deleted Successfully")));
                                              debugPrint('Delete ======== Success ✔');

                                            } else {
                                              debugPrint('Delete ======= Unsuccessful ❌');
                                            }


                                          },
                                        ),
                                        GestureDetector(
                                          onTap: () {
                                            Clipboard.setData(
                                                ClipboardData(text: coupon.code.toString()));
                                            ScaffoldMessenger.of(context).showSnackBar(
                                              SnackBar(
                                                  content: Text('Coupon code copied!')),
                                            );
                                          },
                                          child: Icon(Icons.copy, size: 18, color: Colors.grey),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                                UIHelper.verticalSpace(10.h),

                                // Discount + Validity
                                Row(
                                  children: [
                                    Container(
                                      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                      decoration: BoxDecoration(
                                        color: Color(0xffDA8661),
                                        borderRadius: BorderRadius.circular(6),
                                      ),
                                      child: Text(
                                        discountText,
                                        style: TextFontStyle.urbanist10W600.copyWith(
                                          fontSize: 12,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ),
                                    UIHelper.horizontalSpace(10),
                                    Text(
                                      "Valid: ${coupon.validFrom} → ${coupon.validTo}",
                                      style: TextFontStyle.urbanist10W400.copyWith(
                                        fontSize: 12,
                                        color: Colors.grey[600],
                                      ),
                                    ),
                                  ],
                                ),
                                UIHelper.verticalSpace(10.h),

                                // Usage
                                Text(
                                  "Usage: ${coupon.usedCount} of ${coupon.usageLimit}",
                                  style: TextFontStyle.urbanist10W400.copyWith(
                                    fontSize: 12,
                                    color: Colors.grey[600],
                                  ),
                                )
                              ],
                            ),
                          ),
                        );
                      },
                    );
                  }),

            )
          ],
        ),
      ),
    );
  }

  void _showCreateCouponBottomSheet(BuildContext context) {
    String discountType = 'percentage';
    TextEditingController codeController = TextEditingController();
    TextEditingController discountController = TextEditingController();
    TextEditingController usageLimitController = TextEditingController();
    DateTime? validFrom;
    DateTime? validTo;
    bool isLoading = false;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(16))),
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return Padding(
              padding: EdgeInsets.only(
                left: 24,
                right: 24,
                top: 16,
                bottom: MediaQuery.of(context).viewInsets.bottom + 16,
              ),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Text("Create Coupon", style: TextStyle(fontWeight: FontWeight.w600, fontSize: 18)),
                    UIHelper.verticalSpace(12.h),
                    TextField(controller: codeController, decoration: InputDecoration(labelText: "Code")),
                    UIHelper.verticalSpace(8.h),

                    Row(
                      children: [
                        Expanded(
                          child: RadioListTile<String>(
                            dense: true,
                            contentPadding: EdgeInsets.zero,
                            title: Text('Percentage'),
                            value: 'percentage',
                            groupValue: discountType,
                            onChanged: (value) {
                              setModalState(() => discountType = value!);
                            },
                          ),
                        ),
                        Expanded(
                          child: RadioListTile<String>(
                            dense: true,
                            contentPadding: EdgeInsets.zero,
                            title: Text('Amount'),
                            value: 'amount',
                            groupValue: discountType,
                            onChanged: (value) {
                              setModalState(() => discountType = value!);
                            },
                          ),
                        ),
                      ],
                    ),

                    TextField(
                      controller: discountController,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        labelText: discountType == 'percentage' ? "Discount %" : "Discount \$",
                      ),
                    ),
                    UIHelper.verticalSpace(8.h),

                    InkWell(
                      onTap: () async {
                        final picked = await showDatePicker(
                          context: context,
                          initialDate: DateTime.now(),
                          firstDate: DateTime(2024),
                          lastDate: DateTime(2030),
                        );
                        if (picked != null) setModalState(() => validFrom = picked);
                      },
                      child: InputDecorator(
                        decoration: InputDecoration(labelText: "Valid From"),
                        child: Text(validFrom != null
                            ? dateFormatter.format(validFrom!)
                            : 'Select Date'),
                      ),
                    ),
                    UIHelper.verticalSpace(8.h),

                    InkWell(
                      onTap: () async {
                        final picked = await showDatePicker(
                          context: context,
                          initialDate: DateTime.now(),
                          firstDate: DateTime(2024),
                          lastDate: DateTime(2030),
                        );
                        if (picked != null) setModalState(() => validTo = picked);
                      },
                      child: InputDecorator(
                        decoration: InputDecoration(labelText: "Valid To"),
                        child: Text(validTo != null
                            ? dateFormatter.format(validTo!)
                            : 'Select Date'),
                      ),
                    ),
                    UIHelper.verticalSpace(8.h),

                    TextField(
                      controller: usageLimitController,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(labelText: "Usage Limit"),
                    ),
                    UIHelper.verticalSpace(16.h),

                    ElevatedButton(
                      onPressed: () async {

                        setState(() {
                          isLoading = true;
                        });

                        bool success = await createCouponApiRxObj.createCouponCode(
                          code: codeController.text,
                          usage_limit: usageLimitController.text,
                          status: 'active',
                          valid_to: validTo.toString(),
                          valid_from: validFrom.toString(),
                          discount_percentage: discountType == 'percentage' ? discountController.text : "0",
                          discount_amount: discountType == 'percentage' ? "0" :discountController.text,


                        );

                        setState(() {
                          isLoading = false;
                        });

                        if (success) {
                          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Created")));
                          getDoctorCouponRxObj.getDoctorCoupons();
                          Navigator.pop(context);
                          debugPrint('Add======== Success ✔');
                        } else {
                          setState(() {
                            isLoading = false;
                          });
                          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Failed")));
                          Navigator.pop(context);

                          debugPrint('Add======= Unsuccessful ❌');
                        }

                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0xffDA8661),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      ),
                      child: Text("Create", style: TextStyle(color: Colors.white)),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}
