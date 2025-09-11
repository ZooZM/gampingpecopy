import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import '../route/paths.dart';
import '../widgeta/contex.dart';
import 'dioClient.dart';
import 'api_constants.dart';
import 'network_state.dart';

// network_service
class NetworkService {
  final DioClient _dioClient;

  NetworkService(this._dioClient);

  ///----the upper code is the original code
  Future<Response> _httpMethodHandler({
    required String endpoint,
    required HttpMethods method,
    Map<String, dynamic>? queryParams,
    Map<String, dynamic>? headers,
    dynamic data,
    String? mockupResponsePath,
    bool? isFormData,
    Options? options,
  }) async {
    switch (method) {
      case HttpMethods.get:
        return await _dioClient.getRequest(
          endpoint: endpoint,
          queryParams: queryParams,
          mockupResponsePath: mockupResponsePath,
        );
      case HttpMethods.post:
        return await _dioClient.postRequest(
          headers: headers,
          endpoint: endpoint,
          queryParams: queryParams,
          data: data!,
          isFormData: isFormData,
          mockupResponsePath: mockupResponsePath,
          options: options,
        );
      case HttpMethods.put:
        return await _dioClient.putRequest(
          endpoint: endpoint,
          queryParams: queryParams,
          data: data!,

          options: options,
        );
      case HttpMethods.delete:
        return await _dioClient.deleteRequest(
          endpoint: endpoint,
          queryParams: queryParams,
          data: data,
        );
    }
  }

  Future<NetworkState<T>> invokeRequest<T>({
    required String endpoint,
    required HttpMethods method,
    required T Function(dynamic) converter,
    Map<String, dynamic>? queryParams,
    dynamic data,
    bool? isFormData,
    String? mockupResponsePath,
    bool? isMockupRequest,
    bool sendAsRawJson = false,
    bool isXWwwForm = false,
    bool isRestrictedEndPoint = true,
    ENVIRONMENT? overrideEnvironment,
  }) async {
    APiConstants.isRestrictedEndPoint = isRestrictedEndPoint;
    // print('isRestrictedEndPoint invoke $isRestrictedEndPoint  \n APiConstants =${APiConstants.isRestrictedEndPoint} \nin endpoint $endpoint');

    if (overrideEnvironment != null) {
      APiConstants.environment = overrideEnvironment;
      print('Override environment: $overrideEnvironment');
    } else {
      APiConstants.environment = ENVIRONMENT.DEV;
    }
    String? baseUrl = APiConstants.getENVUrl;

    if (baseUrl.isEmpty) {
      return NetworkState<T>.error(
        message: 'Base URL is not set.',
        errorList: ['Base URL is missing'],
      );
    }

    final modifiedEndpoint = "$baseUrl$endpoint";
    final options = (!isRestrictedEndPoint)
        ? Options(headers: null)
        : Options(
            headers: {
              'Content-Type': isXWwwForm
                  ? 'application/x-www-form-urlencoded'
                  : (sendAsRawJson ? 'application/json' : 'application/json'),
            },
          );

    try {
      final response = await _httpMethodHandler(
        endpoint: modifiedEndpoint,
        method: method,
        data: data,
        queryParams: queryParams,
        isFormData: isFormData,
        mockupResponsePath: mockupResponsePath,
        options: options,
      );

      ///Before the error   the bottom code
      if (response.statusCode == 200 || response.statusCode == 201) {
        // Check if the response contains a 'status' field indicating an error
        if (response.data is Map<String, dynamic>) {
          final mapData = response.data as Map<String, dynamic>;
          if (mapData.containsKey('status') &&
              mapData['status'] is int &&
              mapData['status'] > 400) {
            return NetworkState<T>.error(
              message:
                  'Error status in response body:\nStatus: ${mapData['status']} , Msg is: ${mapData['message']}',
              errorList: ['Error status in body'],
            );
          }
          return NetworkState<T>.success(data: converter(mapData));
        } else if (response.data is List) {
          // No "status" check here because it's a List
          return NetworkState<T>.success(data: converter(response.data));
        } else {
          return NetworkState<T>.error(
            message: 'Invalid response format: Expected Map or List',
            errorList: ['Invalid response format'],
          );
        }
      } else {
        return NetworkState<T>.error(
          message: 'Error status: ${response.statusCode}',
          errorList: ['Error status'],
        );
      }
    } catch (e) {
      return NetworkState<T>.error(message: e.toString());
    }
  }
}

void _handleUnauthorized() {
  WidgetsBinding.instance.addPostFrameCallback((_) {
    // لو بتستخدم Navigator
    Navigator.pushNamedAndRemoveUntil(
      ConText.context!,
      AppPaths.loginScreen,
      (route) => false,
    );
  });
}

Future<NetworkState<T>> _handleError<T>(
  DioException dioException, {
  Future<NetworkState<T>?> Function()? onTokenExpired,
}) async {
  if (dioException.type == DioExceptionType.connectionTimeout ||
      dioException.type == DioExceptionType.receiveTimeout) {
    return NetworkState<T>.error(message: 'connection_time_out');
  } else if (dioException.response == null) {
    return NetworkState<T>.error(
      message: 'Something went wrong please, Try Again ---',
    );
  } else if (dioException.response?.statusCode == 401) {
    print(' ========= > {401}');
    // final tokenRefreshed = await onTokenExpired();

    return NetworkState<T>.error(message: 'unAuthorized');
  } else if (dioException.response?.statusCode == 502) {
    return NetworkState<T>.error(message: 'Bad Gateway');
  } else if (dioException.response?.statusCode == 500) {
    return NetworkState<T>.error(message: 'Server Error Try Again Later');
  } else if (dioException.response?.statusCode == 404) {
    return NetworkState<T>.error(message: '404');
  } else if (dioException.response?.statusCode == 400) {
    return NetworkState<T>.error(
      message: dioException.response?.data['message'] ?? 'Something went wrong',
      errorList: (dioException.response?.data?['errorList'] as List?)
          ?.map((e) => e.toString())
          .toList(),
    );
  } else if (dioException.response?.data == null) {
    return NetworkState<T>.error(
      message: 'Something went wrong please, Try Again',
    );
  } else {
    return NetworkState<T>.error(
      message: 'Something went wrong please, Try Again',
    );
  }
}

enum HttpMethods { get, post, put, delete }
