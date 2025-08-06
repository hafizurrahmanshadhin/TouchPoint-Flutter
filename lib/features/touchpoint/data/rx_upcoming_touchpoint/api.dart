import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:tbriggs/features/touchpoint/model/upcoming_touchpoint_Model.dart';
import 'package:tbriggs/networks/endpoints.dart';
import 'package:tbriggs/networks/exception_handler/data_source.dart';

import '../../../../../../networks/dio/dio.dart';

final class GetUpcomingTouchpointApi {
  static final GetUpcomingTouchpointApi _singleton =
      GetUpcomingTouchpointApi._internal();
  GetUpcomingTouchpointApi._internal();
  static GetUpcomingTouchpointApi get instance => _singleton;

  Future<UpcomingTouchpointmodel> getUpcomingTouchPoint() async {
    try {
      Response response = await getHttp(
        Endpoints.upcomingtouchPoint(),
      );
      if (response.statusCode == 200) {
        final data =
            UpcomingTouchpointmodel.fromRawJson(json.encode(response.data));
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
