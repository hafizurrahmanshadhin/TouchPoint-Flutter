import 'dart:convert';

class UpcomingTouchpointmodel {
  bool? status;
  String? message;
  int? code;
  List<Datum>? data;

  UpcomingTouchpointmodel({
    this.status,
    this.message,
    this.code,
    this.data,
  });

  UpcomingTouchpointmodel copyWith({
    bool? status,
    String? message,
    int? code,
    List<Datum>? data,
  }) =>
      UpcomingTouchpointmodel(
        status: status ?? this.status,
        message: message ?? this.message,
        code: code ?? this.code,
        data: data ?? this.data,
      );

  factory UpcomingTouchpointmodel.fromRawJson(String str) =>
      UpcomingTouchpointmodel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory UpcomingTouchpointmodel.fromJson(Map<String, dynamic> json) =>
      UpcomingTouchpointmodel(
        status: json["status"],
        message: json["message"],
        code: json["code"],
        data: json["data"] == null
            ? []
            : List<Datum>.from(json["data"]!.map((x) => Datum.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "message": message,
        "code": code,
        "data": data == null
            ? []
            : List<dynamic>.from(data!.map((x) => x.toJson())),
      };
}

class Datum {
  int? id;
  String? name;
  String? contactMethod;
  DateTime? scheduledDate;

  Datum({
    this.id,
    this.name,
    this.contactMethod,
    this.scheduledDate,
  });

  Datum copyWith({
    int? id,
    String? name,
    String? contactMethod,
    DateTime? scheduledDate,
  }) =>
      Datum(
        id: id ?? this.id,
        name: name ?? this.name,
        contactMethod: contactMethod ?? this.contactMethod,
        scheduledDate: scheduledDate ?? this.scheduledDate,
      );

  factory Datum.fromRawJson(String str) => Datum.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        id: json["id"],
        name: json["name"],
        contactMethod: json["contact_method"],
        scheduledDate: json["scheduled_date"] == null
            ? null
            : DateTime.parse(json["scheduled_date"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "contact_method": contactMethod,
        "scheduled_date":
            "${scheduledDate!.year.toString().padLeft(4, '0')}-${scheduledDate!.month.toString().padLeft(2, '0')}-${scheduledDate!.day.toString().padLeft(2, '0')}",
      };
}
