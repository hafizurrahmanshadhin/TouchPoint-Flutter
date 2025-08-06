import 'package:dio/dio.dart';
import 'package:rxdart/streams.dart';
import 'package:tbriggs/features/subscription/data/rx_choose_subscription/api.dart';
import 'package:tbriggs/features/subscription/model/chooseSubscriptionModel.dart';
import 'package:tbriggs/helpers/toast.dart';
import 'package:tbriggs/helpers/navigation_service.dart';
import 'package:tbriggs/helpers/all_routes.dart';
import 'package:tbriggs/networks/rx_base.dart';

final class ChooseSubscriptionRx
    extends RxResponseInt<ChoosesubscriptionsModel> {
  final api = ChooseSubscriptionApi.instance;

  ChooseSubscriptionRx({required super.empty, required super.dataFetcher});

  ValueStream get getFileData => dataFetcher.stream;

  Future<bool> chooseSubscriptionPlan({
    required int plan_id,
  }) async {
    try {
      ChoosesubscriptionsModel data =
          await api.chooseSubscriptionPlan(plan_id: plan_id);
      handleSuccessWithReturn(data);
      return true;
    } catch (error) {
      return handleErrorWithReturn(error);
    }
  }

  @override
  handleErrorWithReturn(dynamic error) {
    if (error is DioException && error.response != null) {
      final message = error.response!.data["message"];
      final statusCode = error.response!.statusCode;

      // Check if it's a free plan limit error
      if (statusCode == 403 ||
          (message is String &&
              message.toLowerCase().contains('free plan limit'))) {
        // Navigate to subscription screen
        NavigationService.navigateTo(Routes.subscriptionScreen);
        ToastUtil.showShortToast(
            "Free plan limit reached. Please upgrade your plan.");
        return false;
      }

      if (message is String) {
        ToastUtil.showShortToast(message);
        return false;
      }
    }

    // Default error message if no message found
    final defaultMessage = "Something went wrong";
    ToastUtil.showShortToast(defaultMessage);
    return false;
  }
}
