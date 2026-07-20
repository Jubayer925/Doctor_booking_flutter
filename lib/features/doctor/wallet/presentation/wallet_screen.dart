import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:weslley_brito/assets_helper/app_colors.dart';
import 'package:weslley_brito/common_widgets/auth_button.dart';
import 'package:weslley_brito/features/doctor/wallet/model/my_wallet_model.dart';
import 'package:weslley_brito/features/doctor/wallet/model/transaction_model.dart';
import 'package:weslley_brito/features/doctor/wallet/widget/transaction_filter.dart';
import 'package:weslley_brito/helpers/all_routes.dart';
import 'package:weslley_brito/helpers/navigation_service.dart';
import 'package:weslley_brito/helpers/ui_helpers.dart';
import 'package:weslley_brito/networks/api_acess.dart';
import '../../../../assets_helper/app_fonts.dart';
import '../../../../assets_helper/app_icons.dart';
import '../../../../assets_helper/app_image.dart';
import '../../../../common_widgets/loading_dialogue.dart';

class WalletScreen extends StatefulWidget {
  const WalletScreen({super.key});

  @override
  State<WalletScreen> createState() => _WalletScreenState();
}

class _WalletScreenState extends State<WalletScreen> {

  var selectedType = "all";
  var selectedStatus = "all";

  @override
  void initState() {
    getMyWalletRxObj.getMyWallet();
    transactionHistoryRxObj.getTransactionHistory();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.cf7f7f7,
      body: Column(
        children: [
          Stack(
            children: [
              Image.asset(AppImages.walletAppBar, height: 132.h, width: double.infinity,fit: BoxFit.cover,),
              Positioned(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Your Wallet",
                      style: TextFontStyle.urbanist10W600.copyWith(fontSize: 16.sp, color: AppColor.cFFFFFF),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Manage all your earnings",
                          style: TextFontStyle.urbanist10W400.copyWith(fontSize: 12.sp, color: AppColor.cFFFFFF),
                        ),
                        GestureDetector(
                            onTap: () async {
                              showDialog(
                                context: context,
                                barrierDismissible: false,
                                builder: (_) => const LoadingDialog(loadText: "Reloading..."),
                              );

                              await getMyWalletRxObj.getMyWallet();
                              await transactionHistoryRxObj.getTransactionHistory();

                              Navigator.of(context, rootNavigator: true).pop();
                            },
                            child: SvgPicture.asset(AppIcons.refresh, height: 24.h, width: 24.w,)
                        )
                      ],
                    )
                  ],
                ),
                left: 24, right: 24, bottom: 23,
              )
            ],
          ),

          UIHelper.verticalSpace(24.h),
          Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    StreamBuilder<MyWalletModel>(
                        stream: getMyWalletRxObj.dataFetcher,
                        builder: (context, snapshot) {
                          if (snapshot.connectionState == ConnectionState.waiting) {
                            return const Center();
                          }

                          if (snapshot.hasError) {
                            return Center(child: Text('Error: ${snapshot.error}'));
                          }

                          if (!snapshot.hasData || snapshot.data?.data == null) {
                            return const Center(child: Text('No profile data available.'));
                          }

                          return Container(
                            width: double.infinity,
                            color: AppColor.cFFFFFF,
                            child: Padding(
                              padding: EdgeInsets.symmetric(horizontal: 24, vertical: 22),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Total Balance",
                                    style: TextFontStyle.urbanist10W500.copyWith(fontSize: 12.sp, color: Color(0xff2b2b34)),
                                  ),
                                  Text(
                                    "R\$ ${snapshot.data?.data?.totalBalance}",
                                    style: TextFontStyle.urbanist10W600.copyWith(fontSize: 20.sp, color: Color(0xff2b2b34)),
                                  ),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Row(
                                        children: [
                                          Text(
                                            "R\$ ${snapshot.data?.data?.withdrawableBalance}",
                                            style: TextFontStyle.urbanist10W700.copyWith(fontSize: 16.sp, color: Color(0xff9734FD)),
                                          ),
                                          Text(
                                            "  withdrawable",
                                            style: TextFontStyle.urbanist10W500.copyWith(fontSize: 16.sp, color: Color(0xff2b2b34)),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                  UIHelper.verticalSpace(24.h),
                                  AuthButton(text: "Withdraw", onTap: () {
                                    NavigationService.navigateTo(Routes.withdrawDetailsScreen);
                                  })
                                ],
                              ),
                            ),
                          );
                        }
                    ),

                    UIHelper.verticalSpace(24.h),
                    StreamBuilder<TransactionModel>(
                        stream: transactionHistoryRxObj.dataFetcher,
                        builder: (context, snapshot) {
                          if (snapshot.connectionState == ConnectionState.waiting) {
                            return const Center(child: CircularProgressIndicator());
                          }

                          if (snapshot.hasError) {
                            return Center(child: Text('Error: ${snapshot.error}'));
                          }

                          if (!snapshot.hasData || snapshot.data?.data == null) {
                            return const Center(child: Text('No profile data available.'));
                          }

                          // Filter transactions based on selectedStatus and selectedType
                          final allTransactions = snapshot.data?.data ?? [];
                          final filteredTransactions = allTransactions.where((value) {
                            final statusLower = value.status.toString().toLowerCase() ;
                            final typeLower = value.type.toString().toLowerCase() ;

                            // Status filtering
                            bool statusMatch = true;
                            if (selectedStatus.toLowerCase() == "successful") {
                              statusMatch = statusLower == "paid" || statusLower == "success";
                            } else if (selectedStatus.toLowerCase() == "pending") {
                              statusMatch = statusLower == "pending";
                            } else if (selectedStatus.toLowerCase() == "failed") {
                              statusMatch = statusLower == "cancelled" || statusLower == "failed";
                            }

                            // Type filtering
                            bool typeMatch = true;
                            if (selectedType.toLowerCase() == "withdrawal") {
                              typeMatch = typeLower == "withdrawal";
                            } else if (selectedType.toLowerCase() == "consultation") {
                              typeMatch = typeLower == "payment";
                            }

                            return statusMatch && typeMatch;
                          }).toList();

                          return Container(
                            color: AppColor.cFFFFFF,
                            width: double.infinity,
                            child: Padding(
                              padding: EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        "Transactions History",
                                        style: TextFontStyle.urbanist10W600.copyWith(fontSize: 12.sp, color: Color(0xff2b2b34)),
                                      ),
                                      GestureDetector(
                                          onTap: () async {
                                            showModalBottomSheet(
                                              context: context,
                                              isScrollControlled: true,
                                              backgroundColor: Colors.transparent,
                                              builder: (_) {
                                                return TransactionFilterModal(
                                                  selectedStatus: selectedStatus,
                                                  selectedType: selectedType,
                                                  onStatusChanged: (status) {
                                                    setState(() {
                                                      selectedStatus = status;
                                                    });
                                                  },
                                                  onTypeChanged: (type) {
                                                    setState(() {
                                                      selectedType = type;
                                                    });
                                                  },
                                                );
                                              },
                                            );
                                          },
                                          child: SvgPicture.asset(AppIcons.filterSvg, height: 24.h, width: 24.w,)
                                      )
                                    ],
                                  ),
                                  UIHelper.verticalSpace(18.h),
                                  ListView.builder(
                                    padding: EdgeInsets.zero,
                                    shrinkWrap: true,
                                    physics: NeverScrollableScrollPhysics(),
                                    itemCount: filteredTransactions.length,
                                    itemBuilder: (context, index) {
                                      final value = filteredTransactions[index];
                                      return Padding(
                                        padding: EdgeInsets.only(bottom: 8),
                                        child: Column(
                                          children: [
                                            Row(
                                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                              children: [
                                                Row(
                                                  children: [
                                                    SvgPicture.asset(
                                                      value.type == "Payment" ? AppIcons.walletWithdraw : AppIcons.walletUp,
                                                      height: 24.h, width: 24.w,
                                                    ),
                                                    UIHelper.horizontalSpace(16.h),
                                                    Column(
                                                      crossAxisAlignment: CrossAxisAlignment.start,
                                                      children: [
                                                        Text(
                                                          value.type == "Payment" ? "Consultation Payment" : value.type.toString(),
                                                          style: TextFontStyle.urbanist10W400.copyWith(fontSize: 16.sp, color: Color(0xff2b2b34)),
                                                        ),
                                                        Text(
                                                          value.date.toString() ,
                                                          style: TextFontStyle.urbanist10W400.copyWith(fontSize: 10.sp, color: Color(0xff888888)),
                                                        ),
                                                      ],
                                                    )
                                                  ],
                                                ),
                                                Column(
                                                  crossAxisAlignment: CrossAxisAlignment.end,
                                                  children: [
                                                    Text(
                                                      "R\$ ${value.amount}",
                                                      style: TextFontStyle.urbanist10W600.copyWith(fontSize: 16.sp, color: Colors.black),
                                                    ),
                                                    UIHelper.horizontalSpace(2),
                                                    Image.asset(
                                                      value.status.toString().toLowerCase() == "cancelled"? AppImages.walletCancelled :
                                                      value.status.toString().toLowerCase() == "pending"?  AppImages.walletPending :
                                                      AppImages.walletSuccess,
                                                      height: 19.h, width: 56.w,
                                                    ),
                                                  ],
                                                )
                                              ],
                                            ),
                                            UIHelper.verticalSpace(16.h),
                                            Container(
                                              height: 1, width: double.infinity,
                                              color: Color(0xffe7e7e7),
                                            )
                                          ],
                                        ),
                                      );
                                    },
                                  )
                                ],
                              ),
                            ),
                          );
                        }
                    ),
                  ],
                ),
              )
          )
        ],
      ),
    );
  }
}
