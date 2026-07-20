import 'dart:convert';

class DoctorNotificationModel {
  bool? success;
  List<Datum>? data;
  String? message;

  DoctorNotificationModel({
    this.success,
    this.data,
    this.message,
  });

  factory DoctorNotificationModel.fromRawJson(String str) =>
      DoctorNotificationModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory DoctorNotificationModel.fromJson(Map<String, dynamic> json) =>
      DoctorNotificationModel(
        success: json["success"],
        data: json["data"] == null
            ? []
            : List<Datum>.from(json["data"]!.map((x) => Datum.fromJson(x))),
        message: json["message"],
      );

  Map<String, dynamic> toJson() => {
    "success": success,
    "data": data == null
        ? []
        : List<dynamic>.from(data!.map((x) => x.toJson())),
    "message": message,
  };
}

class Datum {
  String? id;
  String? type;
  int? consultationId;
  String? specialization;
  String? message;
  String? consultationDate;
  String? consultationStatus;
  Actions? actions;
  dynamic actionType;
  String? readAt;
  String? createdAt;

  Datum({
    this.id,
    this.type,
    this.consultationId,
    this.specialization,
    this.message,
    this.consultationDate,
    this.consultationStatus,
    this.actions,
    this.actionType,
    this.readAt,
    this.createdAt,
  });

  factory Datum.fromRawJson(String str) => Datum.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
    id: json["id"],
    type: json["type"],
    consultationId: json["consultation_id"],
    specialization: json["specialization"],
    message: json["message"],
    consultationDate: json["consultation_date"],
    consultationStatus: json["consultation_status"],
    actions: (json["actions"] is Map && json["actions"].isNotEmpty)
        ? Actions.fromJson(json["actions"])
        : null,
    actionType: json["action_type"],
    readAt: json["read_at"],
    createdAt: json["created_at"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "type": type,
    "consultation_id": consultationId,
    "specialization": specialization,
    "message": message,
    "consultation_date": consultationDate,
    "consultation_status": consultationStatus,
    "actions": actions?.toJson(),
    "action_type": actionType,
    "read_at": readAt,
    "created_at": createdAt,
  };
}

class Actions {
  String? acceptConsultation;
  String? viewConsultation;

  Actions({
    this.acceptConsultation,
    this.viewConsultation,
  });

  factory Actions.fromRawJson(String str) =>
      Actions.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Actions.fromJson(Map<String, dynamic> json) => Actions(
    acceptConsultation: json["accept_consultation"],
    viewConsultation: json["view_consultation"],
  );

  Map<String, dynamic> toJson() => {
    "accept_consultation": acceptConsultation,
    "view_consultation": viewConsultation,
  };
}
