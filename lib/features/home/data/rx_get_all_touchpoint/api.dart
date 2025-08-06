import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:tbriggs/features/home/model/TouchpointListModel.dart';
import 'package:tbriggs/networks/endpoints.dart';
import 'package:tbriggs/networks/exception_handler/data_source.dart';

import '../../../../../../networks/dio/dio.dart';

final class GetalltuchpointApi {
  static final GetalltuchpointApi _singleton = GetalltuchpointApi._internal();
  GetalltuchpointApi._internal();
  static GetalltuchpointApi get instance => _singleton;

  Future<TouchpointListModel> getalltuchpoint() async {
    try {
      Response response = await getHttp(
        Endpoints.touchpointAllList(),
      );

      if (response.statusCode == 200) {
        final data =
            TouchpointListModel.fromRawJson(json.encode(response.data));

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
