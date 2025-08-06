import 'package:dio/dio.dart';
import 'package:rxdart/rxdart.dart';
import 'package:tbriggs/features/auth/data/rx_logout/api.dart';
import 'package:tbriggs/helpers/toast.dart';
import 'package:tbriggs/networks/stream_cleaner.dart';
import '../../../../networks/rx_base.dart';

final class LogOutRX extends RxResponseInt<Map> {
  final api = LogOutApi.instance;

  LogOutRX({required super.empty, required super.dataFetcher});

  ValueStream get getFileData => dataFetcher.stream;

  Future<bool> logOut() async {
    try {
      Map data = await api.logOut();
      handleSuccessWithReturn(data);
      totalDataClean();
      return true;
    } catch (error) {
      return handleErrorWithReturn(error);
    }
  }

  @override
  handleErrorWithReturn(dynamic error) {
    if (error is DioException && error.response != null) {
      ToastUtil.showShortToast(
        error.response!.data["message"] ?? "An error has occurred.",
      );
    } else {
      ToastUtil.showShortToast("A network error has occurred.");
    }
    return false;
  }
}
