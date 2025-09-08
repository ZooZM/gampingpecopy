import 'dart:convert';
import 'dart:developer';

 import 'package:dio/dio.dart';
import 'package:gamingpe/core/api/status_code.dart';
import 'package:gamingpe/networking/interceptors/auth_interceptor.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import '../../networking/api_constants.dart';
import '../error/execptions.dart';
import 'api_consumer.dart';


class DioConsumer implements ApiConsumer {
  final Dio client;

  // String? token ='';

  DioConsumer({required this.client}) {

    client.options
      .baseUrl = APiConstants.BASE_DEV_URL;
    client.interceptors.add(AuthInterceptor());
    client.interceptors.add(PrettyDioLogger(
      requestHeader: true,
      requestBody: true,
      request: true,
      responseBody: true,
      logPrint: (object) {
        log(
          object.toString(),
          name: "PrettyDioLogger :::",
        );
      },
    ));
   }

  @override
  Future<dynamic> get(String path, {Map<String, dynamic>? queryParameters}) async {
    try {
      final response = await client.get(path, queryParameters: queryParameters);
      return _handleResponseAsJson(response);
    } on DioException catch (error) {
      _handleDioError(error);
    }
  }
  @override
  Future post(String path,
      {Map<String, dynamic>? body,
        bool formDataIsEnabled = false,
        Map<String, dynamic>? queryParameters}) async {
    try {
      final response = await client.post(
        path,
        queryParameters: queryParameters,
        // options: Options(
        //   contentType: formDataIsEnabled
        //       ? 'multipart/form-data'
        //       : Headers.jsonContentType,
        // ),
        data: formDataIsEnabled ? FormData.fromMap(body!) : body,
      );
      return _handleResponseAsJson(response);
    } on DioException catch (error) {
      _handleDioError(error);
    }
  }



  @override
  Future put(String path,
      {Map<String, dynamic>? body,
        Map<String, dynamic>? queryParameters}) async {
    try {
      final response =
      await client.put(path, queryParameters: queryParameters, data: body);
      return _handleResponseAsJson(response);
    } on DioException catch (error) {
      _handleDioError(error);
    }
  }

  // dynamic _handleResponseAsJson(Response<dynamic> response) {
  //   print("Raw API Response: ${response.data}"); // Debugging
  //
  //   final responseJson = jsonDecode(response.data.toString());
  //    return responseJson;
  // }
  dynamic _handleResponseAsJson(Response<dynamic> response) {
    print("Raw API Response: ${response.data}"); // Debugging

    if (response.data is Map<String, dynamic> || response.data is List) {
      return response.data; // No need to decode, it's already JSON
    }

    try {
      return jsonDecode(response.data.toString());
    } catch (e) {
      print("JSON Parsing Error: $e");
      throw Exception("Failed to parse response");
    }
  }

  dynamic _handleDioError(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.connectionError:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        throw const FetchDataException();
      case DioExceptionType.badResponse:
        switch (error.response?.statusCode) {
          case StatusCode.badRequest:
            throw const BadRequestException();
          case StatusCode.unauthorized:
          case StatusCode.forbidden:
            throw const UnauthorizedException();
          case StatusCode.notFound:
            throw const NotFoundException();
          case StatusCode.confilct:
            throw const ConflictException();

          case StatusCode.internalServerError:
            throw const InternalServerErrorException();
        }
        break;
      case DioExceptionType.cancel:
        break;
      case DioExceptionType.unknown:
        throw const NoInternetConnectionException();

      case DioExceptionType.badCertificate:
        break;
    }
  }
}
