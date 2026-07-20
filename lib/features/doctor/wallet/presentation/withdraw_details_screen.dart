import 'package:flutter/material.dart';
import 'package:weslley_brito/helpers/navigation_service.dart';
import 'package:weslley_brito/networks/api_acess.dart';

import '../../../../helpers/toast.dart';

class WithdrawDetailsScreen extends StatefulWidget {
  const WithdrawDetailsScreen({super.key});

  @override
  State<WithdrawDetailsScreen> createState() => _WithdrawDetailsScreenState();
}

class _WithdrawDetailsScreenState extends State<WithdrawDetailsScreen> {

  bool isLoading = false;
  TextEditingController amountController = TextEditingController();
  TextEditingController numberController = TextEditingController();
  TextEditingController bankNameController = TextEditingController();
  TextEditingController accountHolderController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    final _formKey = GlobalKey<FormState>();

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Withdraw Details"),
        backgroundColor: Color(0xffaf95fa),
      ),
      body: Stack(
        children: [
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    const SizedBox(height: 20),
                    TextFormField(
                      controller: amountController,
                      decoration: const InputDecoration(
                        labelText: "Amount",
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(Icons.currency_exchange),
                      ),
                      keyboardType: TextInputType.number,
                      validator: (value) =>
                      value == null || value.isEmpty ? "Enter amount" : null,
                    ),

                    const SizedBox(height: 16),
                    TextFormField(
                      controller: numberController,
                      decoration: const InputDecoration(
                        labelText: "Account Number",
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(Icons.credit_card),
                      ),
                      keyboardType: TextInputType.number,
                      validator: (value) => value == null || value.isEmpty
                          ? "Enter account number"
                          : null,
                    ),

                    const SizedBox(height: 16),
                    TextFormField(
                      controller: bankNameController,
                      decoration: const InputDecoration(
                        labelText: "Bank Name",
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(Icons.account_balance),
                      ),
                      validator: (value) =>
                      value == null || value.isEmpty ? "Enter bank name" : null,
                    ),

                    const SizedBox(height: 16),
                    TextFormField(
                      controller: accountHolderController,
                      decoration: const InputDecoration(
                        labelText: "Account Holder Name",
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(Icons.person),
                      ),
                      validator: (value) => value == null || value.isEmpty
                          ? "Enter account holder name"
                          : null,
                    ),

                    const Spacer(),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          backgroundColor: Color(0xffaf95fa),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        onPressed: () async {
                          if (_formKey.currentState!.validate()) {

                            setState(() {
                              isLoading = true;
                            });

                            bool success = await withdrawRxObj.withdrawNow(
                                amount: amountController.text,
                                payment_method: "Bank",
                                account_name: accountHolderController.text,
                                account_number: numberController.text,
                                bank_name: bankNameController.text
                            );

                            setState(() {
                              isLoading = false;
                            });

                            if (success) {
                              ToastUtil.showShortToast("Withdraw Request Sent Successfully");
                              NavigationService.goBack;
                              debugPrint(' ======== Success ✔');
                            } else {
                              debugPrint(' ======= Unsuccessful ❌');
                            }
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text("Fill all things correctly")),
                            );
                          }
                        },
                        child: const Text(
                          "Submit",
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white70),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          if (isLoading)
            Container(
              width: double.infinity,
              height: double.infinity,
              color: Colors.black.withOpacity(0.4),
              child: const Center(
                child: CircularProgressIndicator(
                  valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                ),
              ),
            ),
        ],
      )
    );
  }
}
