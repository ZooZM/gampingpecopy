// import 'dart:convert';
// import 'dart:developer';
// import 'dart:ui';
// import 'package:permission_handler/permission_handler.dart';
// import 'package:flutter/services.dart';
// import '../../bases/base_use_cases/app_version_use_case.dart';
// // import '../../featurs/auth/domain/use_cases/get_auth_data.dart';
// // import '../../featurs/sms_screen/domain/use_cases/sms_use_case.dart';
// import 'dart:async';

// import 'package:flutter/material.dart';
// import 'package:flutter_background/flutter_background.dart';
// import 'package:flutter_local_notifications/flutter_local_notifications.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// class SendSmsService with WidgetsBindingObserver {
//   static const platform = MethodChannel('com.example.smsreader/sms');
//   // final SendSmsUseCase sendSmsUseCase;
//   // final GetTokenUseCase getTokenUseCase;
//   // final GetAppVersionUseCase getAppVersionUseCase;
//   final StreamController<int> _messageCountController = StreamController<int>.broadcast();

//   final FlutterLocalNotificationsPlugin _localNotificationsPlugin =
//       FlutterLocalNotificationsPlugin();

//   Timer? _foregroundTimer;
//   Timer? _backgroundTimer;

//   SendSmsService(
//     // {
//     // required this.sendSmsUseCase,
//     // required this.getTokenUseCase,
//     // required this.getAppVersionUseCase,
//   // }
//   ) {
//     WidgetsBinding.instance.addObserver(this);
//     startService();
//     _initializeNotifications();
//     getThePackageInfo();
//     _loadMessageCount();
//   }
//   Future<void> _initializeNotifications() async {
//     const AndroidInitializationSettings initializationSettingsAndroid =
//         AndroidInitializationSettings('@mipmap/ic_launcher');

//     const InitializationSettings initializationSettings =
//         InitializationSettings(
//       android: initializationSettingsAndroid,
//     );

//     await _localNotificationsPlugin.initialize(initializationSettings);
//   }


//   Future<void> _showNotification(String title, String body) async {
//     const AndroidNotificationDetails androidPlatformChannelSpecifics =
//         AndroidNotificationDetails(
//       'background_service_channel',
//       'Background Service',
//       channelDescription: 'This channel is used for background services',
//       importance: Importance.low,
//       priority: Priority.low,
//       showWhen: false,
//     );

//     const NotificationDetails platformChannelSpecifics =
//         NotificationDetails(android: androidPlatformChannelSpecifics);

//     await _localNotificationsPlugin.show(
//         0, title, body, platformChannelSpecifics);
//   }

//   Future<void> startService({int numberOfMessages = 15}) async {
//     final AppLifecycleState? state = WidgetsBinding.instance.lifecycleState;

//     if (state == AppLifecycleState.resumed) {
//       startSendingSmsPeriodically(numberOfMessages: numberOfMessages);
//     } else {
//       await startBackgroundService();
//     }
//   }




// // Save the count
//   Future<void> _saveMessageCount() async {
//     final prefs = await SharedPreferences.getInstance();
//     await prefs.setInt('messagesSent', _messagesSent);
//   }

// // Load the count
//   Future<void> _loadMessageCount() async {
//     final prefs = await SharedPreferences.getInstance();
//     _messagesSent = prefs.getInt('messagesSent') ?? 0;
//     print('Loaded message count: $_messagesSent');
//   }

//   int _messagesSent=0;
// get messagesSentNumber => _messagesSent;


//   Stream<int> get messageCountStream => _messageCountController.stream;

//   void incrementMessageCount(int messagesSentInCurrentBatch) {
//     _messagesSent += messagesSentInCurrentBatch;
//     // _messagesSent += 1;
//     _messageCountController.add(_messagesSent);
//   }
//   /// Send a list of SMS
//   Future<void> sendListOfSms(List<Map<String, dynamic>> smsList) async {
//       final smsResult = await sendSmsUseCase.call(messages: smsList);

//       smsResult.whenOrNull(
//         success: (data) {
//           int messagesSentInCurrentBatch = smsList.length;
//           incrementMessageCount(messagesSentInCurrentBatch);
//           print('SMS sent successfully: $data');
//           print('Messages sent so far: $_messagesSent');
//           _saveMessageCount();

//         },
//         error: (message, list) {
//           throw message.toString();
//           print('SMS send failed: $message');
//         },
//       );
//   }



//   void startSendingSmsPeriodically({required int numberOfMessages}) {
//     stopSendingSms();

//     _foregroundTimer = Timer.periodic(const Duration(days: 1), (_) async {     ///Zeina change this into days
//       await fetchAndSendSms(numberOfMessages: numberOfMessages);
//       print('Foreground: Sending SMS...');
//       if (numberOfMessages <= 0) {
//         _.cancel();
//         print('All messages sent.');
//       }
//     });
//   }

//   Future<void> startBackgroundService() async {
//     const androidConfig = FlutterBackgroundAndroidConfig(
//       notificationTitle: 'SMS Service Running',
//       notificationText: 'Fetching and sending SMS in the background',
//       notificationImportance: AndroidNotificationImportance.max,
//       enableWifiLock: true,
//     );

//     final hasPermissions = await _requestPermissions();

//     if (hasPermissions) {
//       final backgroundEnabled =
//           await FlutterBackground.initialize(androidConfig: androidConfig);
//       if (backgroundEnabled) {
//         FlutterBackground.enableBackgroundExecution();
//         _startSmsBackgroundTask();
//         print("Background service started.");
//       } else {
//         print("Failed to enable background service.");
//       }
//     }
//   }

//   var version = '';

//   getThePackageInfo() async {
//     try {
//       final result = await getAppVersionUseCase.call();

//       final data = result.data;

//       if (data != null && data is Map<String, dynamic>) {
//         version = data['version'];
//         log("Version Number: $version and Build Number: ${data['buildNumber']}");
//       } else {
//         throw Exception('Unexpected result format: $result');
//       }
//     } catch (e) {
//       print('Error in GetAppVersionUseCase: $e');

//       throw e;
//     }
//   }

//   Future<void> stopSendingSms() async {
//     _foregroundTimer?.cancel();
//     _backgroundTimer?.cancel();
//     print('Stopped SMS sending tasks.');
//   }

//   Future<void> stopBackgroundService() async {
//     _backgroundTimer?.cancel();
//     FlutterBackground.disableBackgroundExecution();
//     print("Background service stopped.");
//   }

//   Future<bool> _requestPermissions() async {
//     final notificationPermission = await Permission.notification.request();
//     final batteryPermission =
//         await Permission.ignoreBatteryOptimizations.request();

//     if (notificationPermission.isGranted && batteryPermission.isGranted) {
//       return true;
//     }

//     print("Permissions not granted.");
//     return false;
//   }

// bool  isLoading=false;
//   Future<void> fetchAndSendSms({int? numberOfMessages}) async {
//     final smsList = await fetchSMSList(numberOfMessages: numberOfMessages);
//     if (smsList.isNotEmpty) {
//       await sendListOfSms(smsList);
//     }
//   }

//   final _loadingController = StreamController<bool>.broadcast();
//   bool _isLoading = false;

//   Stream<bool> get isLoadingStream => _loadingController.stream;


//   Future<void> submitMessagesListManual(BuildContext context, int numberOfMessages) async {
//     if (_isLoading) return;

//     _isLoading = true;
//     _loadingController.add(true);

//     try {
//       await fetchAndSendSms(numberOfMessages: numberOfMessages);

//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(
//           content: Text(' Messages sent successfully ✅',style:  TextStyle(color: Colors.white),),
//           backgroundColor: Colors.green,
//           duration: Duration(seconds: 2),
//         ),
//       );
//     } catch (e) {
//       // في حالة حدوث خطأ
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(
//           content: Text(' Messages not sent ❌',style:  TextStyle(color: Colors.white),),
//           backgroundColor: Colors.red,
//           duration: Duration(seconds: 2),
//         ),
//       );
//     } finally {
//       _isLoading = false;
//       _loadingController.add(false);
//     }
//   }

//   void dispose() {
//     _loadingController.close();
//     WidgetsBinding.instance.removeObserver(this);

//     _messageCountController.close();
//     stopSendingSms();
//   }

//   Future<List<Map<String, dynamic>>> fetchSMSList(
//       {int? numberOfMessages})
//   async {
//     try {
//       final List<dynamic> smsList = await platform.invokeMethod(
//         'getSMSList',
//         {"numberOfMessages": numberOfMessages },
//       );
//       final deviceInfo = await platform.invokeMethod('getDeviceInfo');
//       List<Map<String, dynamic>> smsData = smsList.map((item) {
//         if (item is Map) {
//           print('Received SMS item:::2 $item');
//           return {
//             "messageId": item["id"].toString(),
//             "messageContent": item["body"].toString(),
//             "receivedDate": DateTime.fromMillisecondsSinceEpoch(
//                     int.tryParse(item["receivedDate"] ?? "0") ?? 0)
//                 .toIso8601String(),
//             "phoneNumber": item["simPhoneNumber"].toString(),

//             "body": item["body"].toString(),
//             "address": item["address"].toString(),


//             "androidId": deviceInfo["androidId"] ?? "Unknown",
//             "deviceModel": deviceInfo["deviceModel"] ?? "Unknown",
//             "manufacturer": deviceInfo["manufacturer"] ?? "Unknown",
//             "androidVersion": deviceInfo["androidVersion"] ?? "Unknown",
//             "appVersion": version ?? '1.0.0',
//           };
//         } else {
//           return <String, String>{};
//         }
//       }).toList();

//       if (numberOfMessages != null && smsData.length > numberOfMessages) {
//         smsData = smsData.sublist(0, numberOfMessages);
//       }
//       return smsData;
//     } on PlatformException catch (e) {
//       print("Failed to get SMS list: '${e.message}'.");
//       return [];
//     }
//   }

//   void _startSmsBackgroundTask() {
//     _backgroundTimer =
//         // Timer.periodic(const Duration(minutes: 5), (timer) async {  ///Zeina change this into days
//         Timer.periodic(const Duration(seconds: 5), (timer) async {
//       await _showNotification(
//         "Background Service",
//         "Fetching and sending SMS at ${DateTime.now()}",
//       );
//       print("Background SMS task executed.");
//     });
//   }




//   // Future<List<Map<String, dynamic>>> searchSmsByAddress(String query) async {
//   //   try {
//   //     final List<dynamic> result = await platform.invokeMethod("searchSMSByAddress", {
//   //       "query": query,
//   //       "numberOfMessages": 400
//   //
//   //     });
//   //     print("Received search result: $result");
//   //     return result.cast<Map<String, dynamic>>();
//   //   } catch (e) {
//   //     print("❌ Error in searchSmsByAddress: $e");
//   //     return [];
//   //   }
//   // }


//   Future<void> sendMessageToServer(
//       {
//     required String messageContent,
//     required String messageId,
//         required  receivedDate,
//   }) async {
//     try {
//       final deviceInfo = await platform.invokeMethod('getDeviceInfo');
//       var message = {
//         "messageId":messageId,
//         "messageContent": messageContent,
//         "receivedDate":
//         DateTime.fromMillisecondsSinceEpoch(
//             int.tryParse(receivedDate ?? "0") ?? 0)
//             .toIso8601String(),
//         "phoneNumber": '',
//         "androidId": deviceInfo["androidId"] ?? "Unknown",
//         "deviceModel": deviceInfo["deviceModel"] ?? "Unknown",
//         "manufacturer": deviceInfo["manufacturer"] ?? "Unknown",
//         "androidVersion": deviceInfo["androidVersion"] ?? "Unknown",
//         "appVersion": version ?? '1.0.0',
//       };
//       final listOfListenedSms=[message];
//       if(listOfListenedSms.isNotEmpty){
//         await sendListOfSms(listOfListenedSms);
//         print("The listen Message sent successfully   $message");
//       }


//     } on PlatformException catch (e) {
//       print("Failed to send SMS: '${e.message}'.");
//     }
//   }

//   int numberOfMessages = 50;

//   @override
//   void didChangeAppLifecycleState(AppLifecycleState state) {
//     print("# -- $state");


//     if (state == AppLifecycleState.resumed) {
//       startSendingSmsPeriodically(numberOfMessages: numberOfMessages);
//       // startSendingSmsPeriodically(numberOfMessages: 15);
//     } else if (state == AppLifecycleState.paused ||
//         state == AppLifecycleState.inactive) {
//       // App moved to the background
//       startBackgroundService();
//     }
//   }
//   Future<List<Map<String, dynamic>>> searchSmsByDateRange(
//       DateTime start, DateTime end,
//       {  Map<String, dynamic> ?deviceInfo, required String version}) async {
//     try {
//       final List<dynamic> result = await platform.invokeMethod("searchSMSByDateRange", {
//         "startDateMillis": start.millisecondsSinceEpoch,
//         "endDateMillis": end.millisecondsSinceEpoch,
//       });

//       // Transform and normalize the data
//       List<Map<String, dynamic>> smsData = result.map((item) {
//         if (item is Map) {
//           print('✅ Received SMS item: $item');

//           final receivedDateStr = item["receivedDate"]?.toString() ?? "0";
//           final receivedDate = DateTime.fromMillisecondsSinceEpoch(
//             int.tryParse(receivedDateStr) ?? 0,
//           ).toIso8601String();

//           return {
//             "messageId": item["id"]?.toString() ?? "Unknown",
//             "messageContent": item["body"]?.toString() ?? "No Content",
//             "receivedDate": receivedDate,
//             "phoneNumber": item["simPhoneNumber"]?.toString() ?? "Unknown",
//             "body": item["body"]?.toString() ?? "No Content",
//             "address": item["address"]?.toString() ?? "Unknown",
//             "androidId": deviceInfo?["androidId"] ?? "Unknown",
//             "deviceModel": deviceInfo?["deviceModel"] ?? "Unknown",
//             "manufacturer": deviceInfo?["manufacturer"] ?? "Unknown",
//             "androidVersion": deviceInfo?["androidVersion"] ?? "Unknown",
//             "appVersion": version,
//           };
//         } else {
//           print("⚠️ Skipped invalid SMS item: $item");
//           return <String, dynamic>{};
//         }
//       }).toList();

//       return smsData;
//     } catch (e) {
//       print("❌ Error in searchSmsByDateRange: $e");
//       return [];
//     }
//   }


// }

// /// Background start function (must be top-level or static)
