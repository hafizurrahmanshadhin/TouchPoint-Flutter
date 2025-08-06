import 'dart:convert';

class CompletedTouchPointModel {
  bool? status;
  String? message;
  int? code;
  List<Datum>? data;

  CompletedTouchPointModel({
    this.status,
    this.message,
    this.code,
    this.data,
  });

  CompletedTouchPointModel copyWith({
    bool? status,
    String? message,
    int? code,
    List<Datum>? data,
  }) =>
      CompletedTouchPointModel(
        status: status ?? this.status,
        message: message ?? this.message,
        code: code ?? this.code,
        data: data ?? this.data,
      );

  factory CompletedTouchPointModel.fromRawJson(String str) =>
      CompletedTouchPointModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory CompletedTouchPointModel.fromJson(Map<String, dynamic> json) =>
      CompletedTouchPointModel(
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
  DateTime? dateline;

  Datum({
    this.id,
    this.name,
    this.contactMethod,
    this.dateline,
  });

  Datum copyWith({
    int? id,
    String? name,
    String? contactMethod,
    DateTime? dateline,
  }) =>
      Datum(
        id: id ?? this.id,
        name: name ?? this.name,
        contactMethod: contactMethod ?? this.contactMethod,
        dateline: dateline ?? this.dateline,
      );

  factory Datum.fromRawJson(String str) => Datum.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        id: json["id"],
        name: json["name"],
        contactMethod: json["contact_method"],
        dateline:
            json["dateline"] == null ? null : DateTime.parse(json["dateline"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "contact_method": contactMethod,
        "dateline":
            "${dateline!.year.toString().padLeft(4, '0')}-${dateline!.month.toString().padLeft(2, '0')}-${dateline!.day.toString().padLeft(2, '0')}",
      };
}
