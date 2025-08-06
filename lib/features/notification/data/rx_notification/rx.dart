import 'package:dio/dio.dart';
import 'package:rxdart/streams.dart';
import 'package:tbriggs/features/notification/data/rx_notification/api.dart';
import 'package:tbriggs/features/notification/model/notification_model.dart';
import 'package:tbriggs/helpers/toast.dart';
import 'package:tbriggs/networks/rx_base.dart';

final class GetNotificationRx extends RxResponseInt<NotificationModel> {
  final api = GetNotificationApi.instance;

  GetNotificationRx({required super.empty, required super.dataFetcher});

  ValueStream get getalltouchppointData => dataFetcher.stream;

  Future<bool> getNotification() async {
    try {
      NotificationModel data = await api.getNotification();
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

      // If the message is a string, show it as a toast and return
      if (message is String) {
        ToastUtil.showShortToast(message);
        return message;
      }
    }

    final defaultMessage = "Something went wrong";
    ToastUtil.showShortToast(defaultMessage);
    return defaultMessage;
  }
}
