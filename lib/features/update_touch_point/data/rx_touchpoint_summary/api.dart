import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:tbriggs/features/update_touch_point/model/touchpoint_summary_model.dart';
import 'package:tbriggs/networks/endpoints.dart';
import 'package:tbriggs/networks/exception_handler/data_source.dart';

import '../../../../../../networks/dio/dio.dart';

final class GetTouchPointSummaryApi {
  static final GetTouchPointSummaryApi _singleton =
      GetTouchPointSummaryApi._internal();
  GetTouchPointSummaryApi._internal();
  static GetTouchPointSummaryApi get instance => _singleton;

  Future<TouchPointSummaryModel> getTouchPointsummary({required int id}) async {
    try {
      Response response = await getHttp(
        Endpoints.touchPointSummary(id),
      );

      if (response.statusCode == 200) {
        final data =
            TouchPointSummaryModel.fromRawJson(json.encode(response.data));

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
