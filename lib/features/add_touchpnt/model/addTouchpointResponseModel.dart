import 'dart:convert';

class AddTouchpointResponseModel {
  bool? status;
  String? message;
  int? code;
  Data? data;

  AddTouchpointResponseModel({
    this.status,
    this.message,
    this.code,
    this.data,
  });

  AddTouchpointResponseModel copyWith({
    bool? status,
    String? message,
    int? code,
    Data? data,
  }) =>
      AddTouchpointResponseModel(
        status: status ?? this.status,
        message: message ?? this.message,
        code: code ?? this.code,
        data: data ?? this.data,
      );

  factory AddTouchpointResponseModel.fromRawJson(String str) =>
      AddTouchpointResponseModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory AddTouchpointResponseModel.fromJson(Map<String, dynamic> json) =>
      AddTouchpointResponseModel(
        status: json["status"],
        message: json["message"],
        code: json["code"],
        data: json["data"] == null ? null : Data.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "message": message,
        "code": code,
        "data": data?.toJson(),
      };
}

class Data {
  int? id;
  String? avatarUrl;
  String? name;
  String? phoneNumber;
  String? contactType;
  String? contactMethod;
  DateTime? touchPointStartDate;
  String? touchPointStartTime;
  String? frequency;
  int? customDays;
  String? notes;

  Data({
    this.id,
    this.avatarUrl,
    this.name,
    this.phoneNumber,
    this.contactType,
    this.contactMethod,
    this.touchPointStartDate,
    this.touchPointStartTime,
    this.frequency,
    this.customDays,
    this.notes,
  });

  Data copyWith({
    int? id,
    String? avatarUrl,
    String? name,
    String? phoneNumber,
    String? contactType,
    String? contactMethod,
    DateTime? touchPointStartDate,
    String? touchPointStartTime,
    String? frequency,
    int? customDays,
    String? notes,
  }) =>
      Data(
        id: id ?? this.id,
        avatarUrl: avatarUrl ?? this.avatarUrl,
        name: name ?? this.name,
        phoneNumber: phoneNumber ?? this.phoneNumber,
        contactType: contactType ?? this.contactType,
        contactMethod: contactMethod ?? this.contactMethod,
        touchPointStartDate: touchPointStartDate ?? this.touchPointStartDate,
        touchPointStartTime: touchPointStartTime ?? this.touchPointStartTime,
        frequency: frequency ?? this.frequency,
        customDays: customDays ?? this.customDays,
        notes: notes ?? this.notes,
      );

  factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        id: json["id"],
        avatarUrl: json["avatar_url"],
        name: json["name"],
        phoneNumber: json["phone_number"],
        contactType: json["contact_type"],
        contactMethod: json["contact_method"],
        touchPointStartDate: json["touch_point_start_date"] == null
            ? null
            : DateTime.parse(json["touch_point_start_date"]),
        touchPointStartTime: json["touch_point_start_time"],
        frequency: json["frequency"],
        customDays: json["custom_days"],
        notes: json["notes"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "avatar_url": avatarUrl,
        "name": name,
        "phone_number": phoneNumber,
        "contact_type": contactType,
        "contact_method": contactMethod,
        "touch_point_start_date":
            "${touchPointStartDate!.year.toString().padLeft(4, '0')}-${touchPointStartDate!.month.toString().padLeft(2, '0')}-${touchPointStartDate!.day.toString().padLeft(2, '0')}",
        "touch_point_start_time": touchPointStartTime,
        "frequency": frequency,
        "custom_days": customDays,
        "notes": notes,
      };
}
