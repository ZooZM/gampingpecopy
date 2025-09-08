
// import '../../featurs/profile/presentaion/componant/profile_options_list.dart';

// class AppIntercepters extends Interceptor {
//   @override
//   void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
//
//     debugPrint('REQUEST[${options.method}] => PATH: ${options.path}');
//     options.headers[AppStrings.contentType] = AppStrings.applicationJson;
//     super.onRequest(options, handler);
//   }
//
//   @override
//   void onResponse(Response response, ResponseInterceptorHandler handler) {
//     debugPrint(
//         'RESPONSE[${response.statusCode}] => PATH: ${response.requestOptions.path}');
//
//     print('Unauthorized Access ==========>  2 ${response.statusCode} || ${response.data['status']}');
//     super.onResponse(response, handler);
//
//     if (response.statusCode == 401) {
//       // sl<AuthCases>().setUserDate(null);
//       // Restart.restartApp();
//
//     }
//     super.onResponse(response, handler);
//
//   }
//
//   @override
//   void onError(DioException err, ErrorInterceptorHandler handler) {
//     debugPrint(
//         'ERROR[${err.response?.statusCode}] => PATH: ${err.requestOptions.path}');
//     super.onError(err, handler);
//   }
// }