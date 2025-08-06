import 'package:dio/dio.dart';
import 'package:rxdart/rxdart.dart';
import 'package:tbriggs/features/subscription/data/rx_subscription/api.dart';
import 'package:tbriggs/features/subscription/model/subscriptionModel.dart';
import '../../../../networks/rx_base.dart';

final class GetSubscriptionPlanRx extends RxResponseInt<SubscriptionsModel> {
  final api = GetSubscriptionPlanApi.instance;

  GetSubscriptionPlanRx({required super.empty, required super.dataFetcher});

  ValueStream get allCoursesStream => dataFetcher.stream;

  Future<void> getSubscription() async {
    try {
      SubscriptionsModel data = await api.getSubscription();
      handleSuccessWithReturn(data);
    } catch (error) {
      return handleErrorWithReturn(error);
    }
  }

  @override
  handleErrorWithReturn(dynamic error) {
    if (error is DioException && error.response != null) {
      final message = error.response!.data["message"];
      if (message is String) return message;
      if (message is Map) {
        return message.values.whereType<List>().map((e) => e.first).join("\n");
      }
    }
    return "Something went wrong";
  }
}
