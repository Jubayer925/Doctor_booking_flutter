import 'dart:convert';

class ClientNotificationModel {
  bool? success;
  List<Datum>? data;
  String? message;

  ClientNotificationModel({
    this.success,
    this.data,
    this.message,
  });

  factory ClientNotificationModel.fromRawJson(String str) => ClientNotificationModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ClientNotificationModel.fromJson(Map<String, dynamic> json) => ClientNotificationModel(
    success: json["success"],
    data: json["data"] == null ? [] : List<Datum>.from(json["data"]!.map((x) => Datum.fromJson(x))),
    message: json["message"],
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
    "message": message,
  };
}

class Datum {
  String? id;
  String? type;
  int? consultationId;
  String? doctor;
  String? specialization;
  String? message;
  DateTime? consultationDate;
  Actions? actions;
  dynamic readAt;
  DateTime? createdAt;

  Datum({
    this.id,
    this.type,
    this.consultationId,
    this.doctor,
    this.specialization,
    this.message,
    this.consultationDate,
    this.actions,
    this.readAt,
    this.createdAt,
  });

  factory Datum.fromRawJson(String str) => Datum.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
    id: json["id"],
    type: json["type"],
    consultationId: json["consultation_id"],
    doctor: json["doctor"],
    specialization: json["specialization"],
    message: json["message"],
    consultationDate: json["consultation_date"] == null ? null : DateTime.parse(json["consultation_date"]),
    actions: json["actions"] == null ? null : Actions.fromJson(json["actions"]),
    readAt: json["read_at"],
    createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "type": type,
    "consultation_id": consultationId,
    "doctor": doctor,
    "specialization": specialization,
    "message": message,
    "consultation_date": consultationDate?.toIso8601String(),
    "actions": actions?.toJson(),
    "read_at": readAt,
    "created_at": createdAt?.toIso8601String(),
  };
}

class Actions {
  String? viewConsultation;

  Actions({
    this.viewConsultation,
  });

  factory Actions.fromRawJson(String str) => Actions.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Actions.fromJson(Map<String, dynamic> json) => Actions(
    viewConsultation: json["view_consultation"],
  );

  Map<String, dynamic> toJson() => {
    "view_consultation": viewConsultation,
  };
}
