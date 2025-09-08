import '../../core/util/app_strings.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../api_constants.dart';
import 'dart:developer';

class AuthInterceptor extends InterceptorsWrapper {
  void logPrint(Object object) {
    log(object.toString(), name: "PrettyDioLogger :::");
  }

  @override
  Future onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    var token = prefs.getString(AppStrings.tokenKey);
    var apiSecret = prefs.getString(AppStrings.apiSecret);
    var apiKey = prefs.getString(AppStrings.apiKey);

    if (kDebugMode) {
      logPrint(
        "Token: $token,\nURL: ${options.uri}  "
        "isRestrictedEndPoint ${APiConstants.isRestrictedEndPoint} "
        "ApiSecret $apiSecret "
        "ApiKey $apiKey",
      );
    }

    if (!APiConstants.isRestrictedEndPoint) {
      options.headers.addAll({
        "x-api-key": "04bf4c634c512af2eca2b7592679463a",
        "x-api-secret":
            "825b2661010209a05eeabdae2323da6806db365541e1e166375a35acfb8b9e20",
        "x-is-mobile-chatbot": true,
      });
    } else {
      options.headers.addAll({
        "Authorization": "Bearer $token",
        "x-api-key": "$apiKey",
        "x-api-secret": "$apiSecret",
      });
    }

    return super.onRequest(options, handler);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    logPrint(
      'RESPONSE[${response.statusCode}] => PATH: ${response.requestOptions.path}',
    );
    super.onResponse(response, handler);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    logPrint(
      'ERROR[${err.response?.statusCode}] => PATH: ${err.requestOptions.path}',
    );
    super.onError(err, handler);
  }
}
