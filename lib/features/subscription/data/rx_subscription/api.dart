import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:tbriggs/features/subscription/model/subscriptionModel.dart';
import 'package:tbriggs/networks/endpoints.dart';

import '../../../../../networks/dio/dio.dart';
import '../../../../networks/exception_handler/data_source.dart';

final class GetSubscriptionPlanApi {
  static final GetSubscriptionPlanApi _singleton =
      GetSubscriptionPlanApi._internal();
  GetSubscriptionPlanApi._internal();
  static GetSubscriptionPlanApi get instance => _singleton;

  Future<SubscriptionsModel> getSubscription() async {
    try {
      Response response = await getHttp(Endpoints.getSubscription());

      if (response.statusCode == 200) {
        final data = SubscriptionsModel.fromRawJson(json.encode(response.data));
        return data;
      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      rethrow;
    }
  }
}
