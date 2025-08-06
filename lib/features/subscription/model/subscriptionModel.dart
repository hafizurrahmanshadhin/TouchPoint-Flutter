import 'dart:convert';

class SubscriptionsModel {
  bool? status;
  String? message;
  int? code;
  List<Datum>? data;

  SubscriptionsModel({
    this.status,
    this.message,
    this.code,
    this.data,
  });

  SubscriptionsModel copyWith({
    bool? status,
    String? message,
    int? code,
    List<Datum>? data,
  }) =>
      SubscriptionsModel(
        status: status ?? this.status,
        message: message ?? this.message,
        code: code ?? this.code,
        data: data ?? this.data,
      );

  factory SubscriptionsModel.fromRawJson(String str) =>
      SubscriptionsModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory SubscriptionsModel.fromJson(Map<String, dynamic> json) =>
      SubscriptionsModel(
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
  String? subscriptionPlan;
  String? price;
  String? billingCycle;
  dynamic touchPoints;
  bool? hasAds;
  bool? icon;

  Datum({
    this.id,
    this.subscriptionPlan,
    this.price,
    this.billingCycle,
    this.touchPoints,
    this.hasAds,
    this.icon,
  });

  Datum copyWith({
    int? id,
    String? subscriptionPlan,
    String? price,
    String? billingCycle,
    dynamic touchPoints,
    bool? hasAds,
    bool? icon,
  }) =>
      Datum(
        id: id ?? this.id,
        subscriptionPlan: subscriptionPlan ?? this.subscriptionPlan,
        price: price ?? this.price,
        billingCycle: billingCycle ?? this.billingCycle,
        touchPoints: touchPoints ?? this.touchPoints,
        hasAds: hasAds ?? this.hasAds,
        icon: icon ?? this.icon,
      );

  factory Datum.fromRawJson(String str) => Datum.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        id: json["id"],
        subscriptionPlan: json["subscription_plan"],
        price: json["price"],
        billingCycle: json["billing_cycle"],
        touchPoints: json["touch_points"],
        hasAds: json["has_ads"],
        icon: json["icon"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "subscription_plan": subscriptionPlan,
        "price": price,
        "billing_cycle": billingCycle,
        "touch_points": touchPoints,
        "has_ads": hasAds,
        "icon": icon,
      };
}
