import 'dart:convert';

class ChoosesubscriptionsModel {
  bool? status;
  String? message;
  int? code;
  Data? data;

  ChoosesubscriptionsModel({
    this.status,
    this.message,
    this.code,
    this.data,
  });

  factory ChoosesubscriptionsModel.fromRawJson(String str) =>
      ChoosesubscriptionsModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory ChoosesubscriptionsModel.fromJson(Map<String, dynamic> json) =>
      ChoosesubscriptionsModel(
        status: json["status"],
        message: json["message"],
        code: json["code"],
        data: json["data"] != null ? Data.fromJson(json["data"]) : null,
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "message": message,
        "code": code,
        "data": data?.toJson(),
      };
}

class Data {
  Subscription? subscription;
  Plan? plan;

  Data({
    this.subscription,
    this.plan,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        subscription: json["subscription"] != null
            ? Subscription.fromJson(json["subscription"])
            : null,
        plan: json["plan"] != null ? Plan.fromJson(json["plan"]) : null,
      );

  Map<String, dynamic> toJson() => {
        "subscription": subscription?.toJson(),
        "plan": plan?.toJson(),
      };
}

class Plan {
  int? id;
  String? subscriptionPlan;
  String? price;
  String? billingCycle;
  dynamic touchPoints; // can be int, String, or null
  bool? hasAds;
  bool? icon;

  Plan({
    this.id,
    this.subscriptionPlan,
    this.price,
    this.billingCycle,
    this.touchPoints,
    this.hasAds,
    this.icon,
  });

  factory Plan.fromJson(Map<String, dynamic> json) => Plan(
        id: json["id"],
        subscriptionPlan: json["subscription_plan"]?.toString(),
        price: json["price"]?.toString(),
        billingCycle: json["billing_cycle"]?.toString(),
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

class Subscription {
  int? id;
  DateTime? startsAt;
  DateTime? expiresAt;
  String? status;

  Subscription({
    this.id,
    this.startsAt,
    this.expiresAt,
    this.status,
  });

  factory Subscription.fromJson(Map<String, dynamic> json) => Subscription(
        id: json["id"],
        startsAt: json["starts_at"] != null
            ? DateTime.tryParse(json["starts_at"])
            : null,
        expiresAt: json["expires_at"] != null
            ? DateTime.tryParse(json["expires_at"])
            : null,
        status: json["status"]?.toString(),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "starts_at": startsAt?.toIso8601String(),
        "expires_at": expiresAt?.toIso8601String(),
        "status": status,
      };
}
