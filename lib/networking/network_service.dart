
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import '../route/paths.dart';
import '../widgeta/contex.dart';
import 'DioClient.dart';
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
  })
  async {
    switch (method) {
      case HttpMethods.get:
        return await _dioClient.getRequest(
          endpoint: endpoint,
          queryParams: queryParams,
          mockupResponsePath: mockupResponsePath,
         );
      case HttpMethods.post:
        return await _dioClient.postRequest(
          headers:headers,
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

  // Future<NetworkState<T>> invokeRequest<T>({
  //   required String endpoint,
  //   required HttpMethods method,
  //   required T Function(dynamic) converter,
  //   Map<String, dynamic>? queryParams,
  //   dynamic data,
  //   bool? isFormData,
  //   String? mockupResponsePath,
  //   bool? isMockupRequest,
  //   bool sendAsRawJson = false,
  //   bool isXWwwForm = false,
  //   bool isRestrictedEndPoint = true,
  //   ENVIRONMENT? overrideEnvironment,
  // }) async
  // {
  //    String? baseUrl;
  //
  //    if (overrideEnvironment != null) {
  //     APiConstants.environment = overrideEnvironment;
  //     print('Override environment: $overrideEnvironment');
  //   } else {
  //     APiConstants.environment = ENVIRONMENT.DEV;
  //   }
  //
  //   baseUrl = APiConstants.getENVUrl;
  //   isRestrictedEndPoint =APiConstants.isRestrictedEndPoint;
  //
  //   if (baseUrl == null || baseUrl.isEmpty) {
  //     return NetworkState<T>.error(
  //       message: 'Base URL is not set.',
  //       errorList: ['Base URL is missing'],
  //     );
  //   }
  //
  //   final modifiedEndpoint = "$baseUrl$endpoint";
  //
  //   if (isMockupRequest == true) {
  //     await Future.delayed(const Duration(seconds: 3));
  //     String jsonString = await rootBundle.loadString(mockupResponsePath!);
  //     Map<String, dynamic> jsonData = jsonDecode(jsonString);
  //     return NetworkState<T>.success(data: converter(jsonData));
  //   }
  //
  //   try {
  //     final modifiedData = isXWwwForm
  //         ? data?.entries.map((e) => '${Uri.encodeComponent(e.key)}=${Uri.encodeComponent(e.value.toString())}').join('&')
  //         : (sendAsRawJson ? jsonEncode(data) : data);
  //
  //     final options = Options(
  //
  //        headers: {
  //          // if
  //         'Content-Type': isXWwwForm
  //             ? 'application/x-www-form-urlencoded'
  //             : (sendAsRawJson ? 'application/json' : 'application/json'),
  //       },
  //     );
  //
  //     final response = await _httpMethodHandler(
  //       endpoint: modifiedEndpoint,
  //       method: method,
  //       data: modifiedData,
  //       queryParams: queryParams,
  //       isFormData: isFormData,
  //       mockupResponsePath: mockupResponsePath,
  //       options:(!isRestrictedEndPoint)? options:null
  //     );
  //
  //     print('RES :: ${response.data.runtimeType} '
  //         '${response.data}');
  //
  //     if (response.statusCode == 200 || response.statusCode == 201) {
  //       print('RES :: ${response.data.runtimeType}');
  //
  //       if (response.data is Map<String, dynamic>) {
  //         if (response.data.containsKey('status')) {
  //           if (response.data['status'] is int &&
  //               (response.data['status'] == 200 ||
  //                   response.data['status'] == 201 ||
  //                   response.data['status'] <= 200)) {
  //             return NetworkState<T>.success(data: converter(response.data));
  //           }
  //           if (response.data['status'] == 401) {
  //             print('Unauthorized Access: ${response.data['status']}');
  //             _handleUnauthorized();
  //             return NetworkState<T>.error(
  //               message: 'unAuthorized',
  //               errorList: ['unAuthorized'],
  //             );
  //           } else {
  //             return NetworkState<T>.error(
  //               message: response.data['message'] ?? '${response.data['status']}',
  //               errorList: [response.data['message'] ?? '${response.data['status']}'],
  //             );
  //           }
  //         } else {
  //           return NetworkState<T>.success(data: converter(response.data));
  //         }
  //       }
  //       else if (response.data is List) {
  //         return NetworkState<T>.success(data: converter(response.data));
  //       } else {
  //         return NetworkState<T>.error(
  //           message: 'Invalid response format: Expected Map or List',
  //           errorList: ['Invalid response format'],
  //         );
  //       }
  //     }
  //     else {
  //       return NetworkState<T>.error(
  //         message: 'Error status: ${response.statusCode}',
  //         errorList: ['Error status'],
  //       );
  //     }
  //   } on SocketException catch (e) {
  //     return NetworkState<T>.error(
  //       message: e.message,
  //       errorList: ['connection_time_out'],
  //     );
  //   } on DioException catch (e) {
  //     final networkErrorState = await _handleError<T>(
  //       e,
  //       onTokenExpired: null,
  //     );
  //     return networkErrorState;
  //   } catch (e) {
  //     return NetworkState<T>.error(
  //       message: e.toString(),
  //     );
  //   }
  // }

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
 APiConstants.isRestrictedEndPoint= isRestrictedEndPoint;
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
        : Options(headers: {
      'Content-Type': isXWwwForm
          ? 'application/x-www-form-urlencoded'
          : (sendAsRawJson ? 'application/json' :
      'application/json'),
    });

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
      // if (response.statusCode == 200 || response.statusCode == 201) {
      //   print("✅ Status Code: ${response.statusCode}");
      //   print("📦 Raw response data type: ${response.data.runtimeType}");
      //   print("📦 Raw response data: ${response.data}");
      //
      //   if (response.data is Map<String, dynamic>) {
      //     print("🧩 Parsing as Map<String, dynamic>");
      //     return NetworkState<T>.success(data: converter(response.data));
      //   } else if (response.data is List) {
      //     print("🧩 Parsing as List<dynamic>");
      //     return NetworkState<T>.success(data: converter(response.data));
      //     // return NetworkState<T>.success(data: converter(response.data));
      //   } else {
      //     print("❌ Invalid response format: ${response.data.runtimeType}");
      //     return NetworkState<T>.error(
      //       message: 'Invalid response format: Expected Map or List',
      //       errorList: ['Invalid response format'],
      //     );
      //   }
      // }
      // else {
      //   print("❌ Error status code: ${response.statusCode}");
      //   print("❌ Response body: ${response.data}");
      //   return NetworkState<T>.error(
      //     message: 'Error status: ${response.statusCode}',
      //     errorList: ['Error status'],
      //   );
      // }
      ///----
      // if (response.statusCode == 200 || response.statusCode == 201) {
      //   print("✅ Status Code: ${response.statusCode}");
      //   print("📦 Raw response data type: ${response.data.runtimeType}");
      //   print("📦 Raw response data: ${response.data}");
      //
      //   try {
      //     final parsedData = converter(response.data); // Delegates parsing logic
      //     return NetworkState<T>.success(data: parsedData);
      //   } catch (e, st) {
      //     print("❌ Converter Exception: $e");
      //     print("📍 StackTrace:\n$st");
      //
      //     return NetworkState<T>.error(
      //       message: 'Error parsing response: ${e.toString()}',
      //       errorList: ['Parsing error'],
      //     );
      //   }
      // } else {
      //   print("❌ Error status code: ${response.statusCode}");
      //   print("❌ Response body: ${response.data}");
      //   return NetworkState<T>.error(
      //     message: 'Error status: ${response.statusCode}',
      //     errorList: ['Error status'],
      //   );
      // }


      ///Before the error   the bottom code
      if (response.statusCode == 200 || response.statusCode == 201) {
        // Check if the response contains a 'status' field indicating an error
        if (response.data is Map<String, dynamic>) {
          final mapData = response.data as Map<String, dynamic>;
          if (mapData.containsKey('status') && mapData['status'] is int && mapData['status'] > 400) {
            return NetworkState<T>.error(
              message: 'Error status in response body:\nStatus: ${mapData['status']} , Msg is: ${mapData['message']  }',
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

    // if (response.statusCode == 200 || response.statusCode == 201) {
      //   if (response.data is Map<String, dynamic>) {
      //
      //     return NetworkState<T>.success(data: converter(response.data));
      //   } else if (response.data is List) {
      //     return NetworkState<T>.success(data: converter(response.data));//enhex wardrobe
      //   } else {
      //     return NetworkState<T>.error(
      //       message: 'Invalid response format: Expected Map or List',
      //       errorList: ['Invalid response format'],
      //     );
      //   }
      // }
      // else {
      //   return NetworkState<T>.error(
      //     message: 'Error status: ${response.statusCode}',
      //     errorList: ['Error status'],
      //   );
      // }
    } catch (e) {
      return NetworkState<T>.error(
        message: e.toString(),
      );
    }
  }
  // Future<NetworkState<T>> invokeRequest<T>({
  //   required String endpoint,
  //   required HttpMethods method,
  //   required T Function(dynamic) converter,
  //   Map<String, dynamic>? queryParams,
  //   dynamic data,
  //   bool? isFormData,
  //   String? mockupResponsePath,
  //   bool? isMockupRequest,
  //   bool sendAsRawJson = false,
  //   ENVIRONMENT? overrideEnvironment,
  // })
  // async {
  //   // Define the base URL
  //   String? baseUrl;
  //
  //   // Check and set the environment if overrideEnvironment is provided
  //   if (overrideEnvironment != null) {
  //     APiConstants.environment = overrideEnvironment;
  //     print('Override environment: $overrideEnvironment');
  //   }
  //
  //   // Get the base URL dynamically
  //   baseUrl = APiConstants.getENVUrl;
  //
  //   // Check if baseUrl is null and handle it gracefully
  //
  //   if (baseUrl == null || baseUrl.isEmpty) {
  //     return NetworkState<T>.error(
  //       message: 'Base URL is not set.',
  //       errorList: ['Base URL is missing'],
  //     );
  //   }
  //
  //    final modifiedEndpoint = "$baseUrl$endpoint";
  //
  //    if (isMockupRequest == true) {
  //     await Future.delayed(
  //       const Duration(seconds: 3),
  //     );
  //
  //     String jsonString = await rootBundle.loadString(mockupResponsePath!);
  //     Map<String, dynamic> jsonData = jsonDecode(jsonString);
  //     return NetworkState<T>.success(data: converter(jsonData));
  //   }
  //
  //   try {
  //     final modifiedData = sendAsRawJson ? jsonEncode(data) : data;
  //
  //     final options = Options(
  //       headers: {
  //         if (sendAsRawJson) 'Content-Type': 'application/json',
  //       },
  //     );
  //
  //     final response = await _httpMethodHandler(
  //       endpoint: modifiedEndpoint,
  //       method: method,
  //       data: modifiedData,
  //       queryParams: queryParams,
  //       isFormData: isFormData,
  //       mockupResponsePath: mockupResponsePath,
  //       options: options,
  //     );
  //
  //     if (response.statusCode == 200 || response.statusCode == 201) {
  //       if (response.data is Map<String, dynamic>) {
  //         if (response.data.containsKey('status')) {
  //           if (response.data['status'].runtimeType==int && response.data['status'] == 200
  //               || response.data['status'].runtimeType==int && response.data['status'] ==  201
  //           || response.data['status'].runtimeType==String
  //           ||  response.data['status'].runtimeType==int && response.data['status']<=200
  //           ) {
  //             print('status Access ==========> ${(response.data['status'])}  || ${response.statusCode} ||'
  //                 '${response.data['status'].runtimeType}');
  //
  //             return NetworkState<T>.success(data: converter(response.data));
  //           }
  //           if(response.data['status'] == 401) {
  //             print('Unauthorized Access ==========> ${(response.data['status'])}  || ${response.statusCode}');
  //
  //             _handleUnauthorized();
  //             return NetworkState<T>.error(
  //               message: 'unAuthorized',
  //               errorList: ['unAuthorized'],
  //             );
  //           }
  //            else {
  //             return NetworkState<T>.error(
  //               message: response.data['message'] ?? '${response.data['status']}',
  //               errorList: [response.data['message'] ?? '${response.data['status']}'],
  //             );
  //           }
  //         } else {
  //           return NetworkState<T>.success(data: converter(response.data));
  //         }
  //       } else if (response.data is List) {
  //         return NetworkState<T>.success(data: converter(response.data));
  //       }
  //
  //       else {
  //         return NetworkState<T>.error(
  //           message: 'Invalid response format: Expected Map or List',
  //           errorList: ['Invalid response format'],
  //         );
  //       }
  //
  //     } else {
  //       return NetworkState<T>.error(
  //         message: 'Error status: ${response.statusCode}',
  //         errorList: ['Error status'],
  //       );
  //     }
  //   } on SocketException catch (e) {
  //     return NetworkState<T>.error(
  //       message: e.message,
  //       errorList: ['connection_time_out'],
  //     );
  //   } on DioException catch (e) {
  //     final networkErrorState = await _handleError<T>(
  //       e,
  //       onTokenExpired: null,
  //     );
  //
  //     return networkErrorState;
  //   } catch (e) {
  //     return NetworkState<T>.error(
  //       message: e.toString(),
  //     );
  //   }
  //   }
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


  Future<NetworkState<T>> _handleError<T>(DioException dioException,
    {Future<NetworkState<T>?> Function()? onTokenExpired})
  async {
  // String contentType =
  //     dioException.response?.headers['content-type']?.first ?? 'unknown';

  // if (contentType == 'application/jose') {
  //   final dncryptedData =
  //       await EncryptionUtil.makeDecryptOfJson(dioException.response?.data);
  //   dioException.response?.data = dncryptedData;
  // }

  if (dioException.type == DioExceptionType.connectionTimeout ||
      dioException.type == DioExceptionType.receiveTimeout) {
    return NetworkState<T>.error(
      message: 'connection_time_out',
    );
  } else if (dioException.response == null) {
    return NetworkState<T>.error(
        message: 'Something went wrong please, Try Again ---');
  } else if (dioException.response?.statusCode == 401) {
    print(' ========= > {401}');
    // final tokenRefreshed = await onTokenExpired();
    // if (tokenRefreshed != null) {
    //   return tokenRefreshed;
    // } else {
    //   showToast(
    //     'Session Time out Login Again',
    //     dismissOtherToast: true,
    //   );
    //   Modular.to.navigate(
    //     AuthenticationModule.authenticationRoute,
    //   );
    // }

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
        message: 'Something went wrong please, Try Again');
  } else {
    return NetworkState<T>.error(
        message: 'Something went wrong please, Try Again');
  }
}

enum HttpMethods {
  get,
  post,
  put,
  delete,
}
