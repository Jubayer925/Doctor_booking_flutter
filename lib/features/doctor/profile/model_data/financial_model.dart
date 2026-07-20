class FinancialDetailModel {
  bool? success;
  FinancialData? data;
  String? message;

  FinancialDetailModel({this.success, this.data, this.message});

  FinancialDetailModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    data = json['data'] != null ? FinancialData.fromJson(json['data']) : null;
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['success'] = success;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    data['message'] = message;
    return data;
  }
}

class FinancialData {
  FinancialInformation? financialInformation;

  FinancialData({this.financialInformation});

  FinancialData.fromJson(Map<String, dynamic> json) {
    financialInformation = json['financial_information'] != null
        ? FinancialInformation.fromJson(json['financial_information'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    if (financialInformation != null) {
      data['financial_information'] = financialInformation!.toJson();
    }
    return data;
  }
}

class FinancialInformation {
  String? cpf;
  String? bank;
  String? accountType;
  String? accountNumber;
  String? dv;
  String? currentAccountNumber;
  String? currentDv;

  FinancialInformation({
    this.cpf,
    this.bank,
    this.accountType,
    this.accountNumber,
    this.dv,
    this.currentAccountNumber,
    this.currentDv,
  });

  FinancialInformation.fromJson(Map<String, dynamic> json) {
    cpf = json['cpf'];
    bank = json['bank'];
    accountType = json['account_type'];
    accountNumber = json['account_number'];
    dv = json['dv'];
    currentAccountNumber = json['current_account_number'];
    currentDv = json['current_dv'];
  }

  Map<String, dynamic> toJson() {
    return {
      'cpf': cpf,
      'bank': bank,
      'account_type': accountType,
      'account_number': accountNumber,
      'dv': dv,
      'current_account_number': currentAccountNumber,
      'current_dv': currentDv,
    };
  }
}
