import 'package:dio/dio.dart';
import 'package:rxdart/streams.dart';
import 'package:tbriggs/features/update_touch_point/data/rx_touchpoint_summary/api.dart';
import 'package:tbriggs/features/update_touch_point/model/touchpoint_summary_model.dart';
import 'package:tbriggs/helpers/toast.dart';
import 'package:tbriggs/networks/rx_base.dart';

final class GetTouchpointSummaryRX
    extends RxResponseInt<TouchPointSummaryModel> {
  final api = GetTouchPointSummaryApi.instance;

  GetTouchpointSummaryRX({required super.empty, required super.dataFetcher});

  ValueStream get getalltouchppointData => dataFetcher.stream;

  Future<bool> getTouchPointSummary({required int id}) async {
    try {
      TouchPointSummaryModel data = await api.getTouchPointsummary(id: id);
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
