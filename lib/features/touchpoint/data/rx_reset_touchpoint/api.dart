import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:tbriggs/features/touchpoint/model/ResettouchpointModel.dart';
import 'package:tbriggs/networks/endpoints.dart';
import 'package:tbriggs/networks/exception_handler/data_source.dart';

import '../../../../../networks/dio/dio.dart';

final class ResettouchpointApi {
  static final ResettouchpointApi _singleton = ResettouchpointApi._internal();
  ResettouchpointApi._internal();
  static ResettouchpointApi get instance => _singleton;

  Future<ResettouchpointModel> Resettouchpoint({
    required int id,
    required String contact_method,
  }) async {
    try {
      Map data = {
        'contact_method': contact_method,
      };

      Response response = await postHttp(Endpoints.resetTouchpoint(id), data);

      if (response.statusCode == 200) {
        final data =
            ResettouchpointModel.fromRawJson(jsonEncode(response.data));
        // ToastUtil.showShortToast("${data.message}");
        return data;
      } else {
        throw DataSource.DEFAULT.getFailure();
      }
    } catch (error) {
      // Handle generic errors
      rethrow;
    }
  }
}
