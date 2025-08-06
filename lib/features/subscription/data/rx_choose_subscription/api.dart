import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:tbriggs/features/subscription/model/chooseSubscriptionModel.dart';
import 'package:tbriggs/helpers/toast.dart';
import 'package:tbriggs/networks/endpoints.dart';
import 'package:tbriggs/networks/exception_handler/data_source.dart';

import '../../../../../networks/dio/dio.dart';

final class ChooseSubscriptionApi {
  static final ChooseSubscriptionApi _singleton =
      ChooseSubscriptionApi._internal();
  ChooseSubscriptionApi._internal();
  static ChooseSubscriptionApi get instance => _singleton;

  Future<ChoosesubscriptionsModel> chooseSubscriptionPlan({
    required int plan_id,
    bool showToast = false,
  }) async {
    try {
      Map data = {
        "plan_id": plan_id,
      };

      Response response = await postHttp(Endpoints.chooseSubscription(), data);
      print('chooseSubscriptionPlan response status: ${response.statusCode}');
      print('chooseSubscriptionPlan response data: ${response.data}');

      // Check for free plan limit error
      if (response.statusCode == 403) {
        throw DioException(
          requestOptions: response.requestOptions,
          response: response,
          error: "Free plan limit reached",
        );
      }

      if (response.statusCode == 201) {
        final data =
            ChoosesubscriptionsModel.fromRawJson(json.encode(response.data));
        if (showToast) {
          ToastUtil.showShortToast("${data.message}");
        }
        return data;
      } else if (response.statusCode == 200) {
        final data =
            ChoosesubscriptionsModel.fromRawJson(json.encode(response.data));
        if (showToast) {
          ToastUtil.showShortToast("${data.message}");
        }
        return data;
      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      // Handle generic errors
      print('chooseSubscriptionPlan error: $error');
      rethrow;
    }
  }
}
