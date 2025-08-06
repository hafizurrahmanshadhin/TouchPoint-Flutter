import 'package:dio/dio.dart';
import 'package:rxdart/streams.dart';
import 'package:tbriggs/features/home/data/rx_get_personal_touchpoint/api.dart';
import 'package:tbriggs/features/home/model/TouchpointListModel.dart';
import 'package:tbriggs/helpers/toast.dart';
import 'package:tbriggs/networks/rx_base.dart';

final class GetPersonaltouchpointRX extends RxResponseInt<TouchpointListModel> {
  final api = GetPersonalTouchpointApi.instance;

  GetPersonaltouchpointRX({required super.empty, required super.dataFetcher});

  ValueStream get getalltouchppointData => dataFetcher.stream;

  Future<bool> getPersonalTouchPoint() async {
    try {
      TouchpointListModel data = await api.getPersonalTouchPoint();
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
