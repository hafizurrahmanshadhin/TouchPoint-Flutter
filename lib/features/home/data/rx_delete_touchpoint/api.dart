import 'package:dio/dio.dart';
import 'package:tbriggs/helpers/toast.dart';
import 'package:tbriggs/networks/endpoints.dart';
import 'package:tbriggs/networks/exception_handler/data_source.dart';

import '../../../../../networks/dio/dio.dart';

final class DeletetouchpointApi {
  static final DeletetouchpointApi _singleton = DeletetouchpointApi._internal();
  DeletetouchpointApi._internal();
  static DeletetouchpointApi get instance => _singleton;

  Future<bool> Deletetouchpoint({
    required int id,
  }) async {
    try {
      Response response = await deleteHttp(Endpoints.deletetouchPoint(id));

      if (response.statusCode == 200) {
        ToastUtil.showShortToast('TouchPoint was Deleted');
        return true;
      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      // Handle generic errors
      rethrow;
    }
  }
}
