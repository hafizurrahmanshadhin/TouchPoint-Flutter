import 'dart:convert';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:tbriggs/features/touchpoint/model/detailsOfTouchpointModel.dart';
import 'package:tbriggs/helpers/toast.dart';
import 'package:tbriggs/networks/endpoints.dart';
import 'package:tbriggs/networks/exception_handler/data_source.dart';

import '../../../../../networks/dio/dio.dart';

final class GetDetailstouchpointApi {
  static final GetDetailstouchpointApi _singleton =
      GetDetailstouchpointApi._internal();
  GetDetailstouchpointApi._internal();
  static GetDetailstouchpointApi get instance => _singleton;

  Future<DetailsoftouchpointModel> GetDetails({
    required int id,
  }) async {
    try {
      Response response = await getHttp(Endpoints.detailstouchpoint(id));

      if (response.statusCode == 200) {
        final data =
            DetailsoftouchpointModel.fromRawJson(jsonEncode(response.data));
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
