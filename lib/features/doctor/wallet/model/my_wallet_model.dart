import 'dart:convert';

class MyWalletModel {
  bool? success;
  Data? data;
  String? message;

  MyWalletModel({
    this.success,
    this.data,
    this.message,
  });

  factory MyWalletModel.fromRawJson(String str) => MyWalletModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory MyWalletModel.fromJson(Map<String, dynamic> json) => MyWalletModel(
    success: json["success"],
    data: json["data"] == null ? null : Data.fromJson(json["data"]),
    message: json["message"],
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "data": data?.toJson(),
    "message": message,
  };
}

class Data {
  num? totalBalance;
  num? withdrawableBalance;
  List<Transaction>? transactions;

  Data({
    this.totalBalance,
    this.withdrawableBalance,
    this.transactions,
  });

  factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    totalBalance: json["total_balance"],
    withdrawableBalance: json["withdrawable_balance"],
    transactions: json["transactions"] == null ? [] : List<Transaction>.from(json["transactions"]!.map((x) => Transaction.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "total_balance": totalBalance,
    "withdrawable_balance": withdrawableBalance,
    "transactions": transactions == null ? [] : List<dynamic>.from(transactions!.map((x) => x.toJson())),
  };
}

class Transaction {
  int? id;
  String? type;
  String? amount;
  String? status;
  DateTime? date;

  Transaction({
    this.id,
    this.type,
    this.amount,
    this.status,
    this.date,
  });

  factory Transaction.fromRawJson(String str) => Transaction.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Transaction.fromJson(Map<String, dynamic> json) => Transaction(
    id: json["id"],
    type: json["type"],
    amount: json["amount"],
    status: json["status"],
    date: json["date"] == null ? null : DateTime.parse(json["date"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "type": type,
    "amount": amount,
    "status": status,
    "date": date?.toIso8601String(),
  };
}
