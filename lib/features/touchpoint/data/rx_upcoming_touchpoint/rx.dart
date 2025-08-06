import 'package:dio/dio.dart';
import 'package:rxdart/streams.dart';
import 'package:tbriggs/features/touchpoint/data/rx_upcoming_touchpoint/api.dart';
import 'package:tbriggs/features/touchpoint/model/upcoming_touchpoint_Model.dart';
import 'package:tbriggs/helpers/toast.dart';
import 'package:tbriggs/networks/rx_base.dart';

final class GetUpcomingTouhpointRx
    extends RxResponseInt<UpcomingTouchpointmodel> {
  final api = GetUpcomingTouchpointApi.instance;

  GetUpcomingTouhpointRx({required super.empty, required super.dataFetcher});

  ValueStream get getalltouchppointData => dataFetcher.stream;

  Future<bool> getUpcomingTouchPoint() async {
    try {
      UpcomingTouchpointmodel data = await api.getUpcomingTouchPoint();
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
