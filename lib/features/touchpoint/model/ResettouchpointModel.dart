import 'dart:convert';

class ResettouchpointModel {
  bool? status;
  String? message;
  int? code;
  Data? data;

  ResettouchpointModel({
    this.status,
    this.message,
    this.code,
    this.data,
  });

  ResettouchpointModel copyWith({
    bool? status,
    String? message,
    int? code,
    Data? data,
  }) =>
      ResettouchpointModel(
        status: status ?? this.status,
        message: message ?? this.message,
        code: code ?? this.code,
        data: data ?? this.data,
      );

  factory ResettouchpointModel.fromRawJson(String str) =>
      ResettouchpointModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ResettouchpointModel.fromJson(Map<String, dynamic> json) =>
      ResettouchpointModel(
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
  String? badge;
  int? completedCount;
  int? targetCount;

  Data({
    this.badge,
    this.completedCount,
    this.targetCount,
  });

  Data copyWith({
    String? badge,
    int? completedCount,
    int? targetCount,
  }) =>
      Data(
        badge: badge ?? this.badge,
        completedCount: completedCount ?? this.completedCount,
        targetCount: targetCount ?? this.targetCount,
      );

  factory Data.fromRawJson(String str) => Data.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        badge: json["badge"],
        completedCount: json["completed_count"],
        targetCount: json["target_count"],
      );

  Map<String, dynamic> toJson() => {
        "badge": badge,
        "completed_count": completedCount,
        "target_count": targetCount,
      };
}
