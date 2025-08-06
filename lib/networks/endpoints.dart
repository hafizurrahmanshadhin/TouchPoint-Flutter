// ignore_for_file: constant_identifier_names, unnecessary_string_interpolations

// const String url = String.fromEnvironment("BASE_URL");

// const String url = "https://tbriggs0213.softvencefsd.xyz/api";

//const String url = "https://touchpnt.site/api";

// const String url = "http://172.16.100.56:8000/";
const String url = "https://touchpnt.site/api";

// ignore: unnecessary_brace_in_string_interps
const String imageUrl = "${url}";

final class NetworkConstants {
  NetworkConstants._();
  static const ACCEPT = "Accept";
  static const APP_KEY = "App-Key";
  static const ACCEPT_LANGUAGE = "Accept-Language";
  static const ACCEPT_LANGUAGE_VALUE = "pt";
  static const APP_KEY_VALUE = String.fromEnvironment("APP_KEY_VALUE");
  static const ACCEPT_TYPE = "application/json";
  static const AUTHORIZATION = "Authorization";
  static const CONTENT_TYPE = "content-Type";
}

// final class PaymentGateway {
//   PaymentGateway._();
//   static String gateway(String orderId) =>  "https://demo.vivapayments.com/web/checkout?ref={$orderId}";
// }

final class Endpoints {
  Endpoints._();

  static String logIn() => "/auth/socialite-login";
  static String logout() => "/auth/logout";
  static String getSubscription() => "/subscription/list";
  static String chooseSubscription() => "/subscription/choose";
  static String addtouchpoint() => "/touch-points/create";
  static String detailstouchpoint(int id) =>
      "/home/touch-points/show/details/$id";
  static String updatetouchpoint(int id) => "/touch-points/update/$id";
  static String deletetouchPoint(int id) => "/touch-points/delete/$id";
  static String touchpointAllList() => "/home/touch-points/list";
  static String touchpointPersonalList() =>
      "/home/touch-points/list?contact_type=personal";
  static String touchpointBusinessList() =>
      "/home/touch-points/list?contact_type=business";
  static String touchPointSummary(int id) => "/touch-points/summary/$id";
  static String updaetTouchpoint(int id) => "/touch-points/update/$id";
  static String resetTouchpoint(int id) => "/home/touch-points/reset/$id";
  static String completedTouchPoint() => "/touch-points/completed";
  static String upcomingtouchPoint() => "/touch-points/upcoming";
  static String getProfile() => "/profile";

  static String getNotification() => "/notifications";

//firebase notification
  static String deviceInfo() => "/firebase/token/add";

  static String activitychart() => "/touch-points/activity";
}
