import 'dart:async';
import 'dart:developer';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../route/paths.dart';
import '../../../../widgeta/connection_dialog.dart';
import '../../../../widgeta/contex.dart';
import '../../../auth/domain/use_cases/get_auth_data.dart';
import '../../../../bases/base_use_cases/app_version_use_case.dart';
// import '../../../sms_screen/domain/use_cases/sms_use_case.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:url_launcher/url_launcher.dart';

part 'on_boarding_controller_state.dart';

class OnBoardingControllerCubit extends Cubit<SplashState> {
  final GetTokenUseCase getTokenUseCase;
  // final SendSmsService sendSmsService;
  final GetAppVersionFromDBUseCase getAppVersionFromDBUseCase;
  final GetAppVersionUseCase getAppVersionUseCase;

  OnBoardingControllerCubit({
    required this.getTokenUseCase,
    //   required this.sendSmsService,
    required this.getAppVersionUseCase,
    required this.getAppVersionFromDBUseCase,
  }) : super(InitialState()) {
    _saveDeviceToken();
    init();
  }
  String? appVersionFromBackEnd;
  String? appVersionFromApkPackage;
  String? apkLink;

  // checkVersion( ) {
  //   if (appVersionFromApkPackage != appVersionFromBackEnd) {
  //     print('Version mismatch detected. AppVersion from back end: $appVersionFromBackEnd, AppVersion from APK: $appVersionFromApkPackage');
  //
  //     if (apkLink != null) {
  //       displayAnAlertDialog(link: apkLink!);
  //     }
  //
  //     emit(GetAppVersionError());
  //   } else {
  //     if(ConText.context !=null){
  //      ScaffoldMessenger.of(ConText.context!).showSnackBar(
  //       const SnackBar(
  //         content: Text("Your app is up to date!",style: TextStyle(color: Colors.white),),
  //         backgroundColor: Colors.green,
  //         duration: Duration(seconds: 2),
  //       ),
  //     );}
  //   }
  // }

  checkVersion() {
    if (appVersionFromApkPackage != appVersionFromBackEnd) {
      print(
        ' Version mismatch detected. AppVersion from back end:: $appVersionFromBackEnd AppVersion from apk::$appVersionFromApkPackage   }',
      );
      if (apkLink != null) {
        return;
        displayAnAlertDialog(link: apkLink!);
      } else {
        emit(GetAppVersionError());
      }
    }
  }

  init() async {
    try {
      await getAppVersionFromBackEnd();
      await getAppVersionFromApkPackage();
      checkVersion();
    } catch (e) {
      log('Error during initialization: $e');
    }
  }

  getAppVersionFromBackEnd() async {
    try {
      var data = await getAppVersionFromDBUseCase.call();
      data.whenOrNull(
        success: (data) {
          appVersionFromBackEnd = data.version;
          apkLink = data.link;
          print('AppVersion from back end: ${data.version}');
        },
      );
      emit(GetAppVersionFromBESuccess(appVersionFromBackEnd!));
    } catch (e) {
      print('Error in GetAppVersionFromBackEndUseCase: $e');
      emit(GetAppVersionError());
    }
  }

  getAppVersionFromApkPackage() async {
    try {
      final result = await getAppVersionUseCase.call();
      final data = result.data;
      log("AppVersion from APK: $data");
      appVersionFromApkPackage = data['version'];
      // checkVersion();
      emit(GetAppVersionSuccess(appVersionFromApkPackage!));
    } catch (e) {
      print('Error in GetAppVersionFromApkPackage: $e');
      emit(GetAppVersionError());
    }
  }

  static OnBoardingControllerCubit get(BuildContext context) =>
      BlocProvider.of<OnBoardingControllerCubit>(context);

  Future<void> loadData(BuildContext context) async {
    emit(LoadingState());
    try {
      var smsPermission = await Permission.sms.request();
      var phoneStatePermission = await Permission.phone.request();
      // if (!smsPermission.isGranted || !phoneStatePermission.isGranted) {
      //   emit(ErrorState());
      //   showDialogBox(context);
      //   return;
      // }
      String? token;
      await getTokenUseCase.call().then((value) => token = value);
      var connectivityResult = await Connectivity().checkConnectivity();
      if (connectivityResult == ConnectivityResult.none) {
        showDialogBox(context, onRetry: () => loadData(context));
        return;
      }
      print('TTTToken::$token');
      if (token != null) {
        // // List<Map<String, dynamic>> smsList = await sendSmsService.fetchSMSList(
        // //   numberOfMessages: 20,
        // // );
        // if (smsList.isNotEmpty) {
        //   await sendSmsService.fetchAndSendSms(numberOfMessages: 15);
        // }
      }
      if (token != null) {
        // checkVersion();
        if (isUpdateRequiredDialogShown) {
          return;
        }

        emit(
          SuccessState(isOpenedBefore: true, token: token, savedMobile: null),
        );
        Navigator.pushNamedAndRemoveUntil(
          context,
          AppPaths.home,
          (route) => false,
        );
      } else {
        emit(
          SuccessState(isOpenedBefore: false, token: null, savedMobile: null),
        );
        Navigator.pushNamedAndRemoveUntil(
          context,
          AppPaths.onboarding,
          (route) => false,
        );
      }
    } catch (e) {
      log('Error:" $e');
      emit(ErrorState());
    }
  }

  Future<String?> _saveDeviceToken() async {
    String? deviceToken = '@';
    try {
      deviceToken = await FirebaseMessaging.instance.getToken();
    } catch (e) {
      debugPrint('');
    }
    if (deviceToken != null) {
      if (kDebugMode) {
        print('--------Device Token---------- $deviceToken');
      }
    }
    return deviceToken;
  }

  Future<void> requestPermissions() async {
    var smsPermission = await Permission.sms.request();
    var phoneStatePermission = await Permission.phone.request();

    if (smsPermission.isGranted && phoneStatePermission.isGranted) {
      // await sendSmsService.fetchSMSList(numberOfMessages: 15);
    } else {
      log('Permissions not granted');
    }
  }

  var isUpdateRequiredDialogShown = false;
  void displayAnAlertDialog({BuildContext? context, required String link}) {
    if (isUpdateRequiredDialogShown) {
      return;
    }
    isUpdateRequiredDialogShown = true;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      showDialog(
        context: context ?? ConText.context!,
        barrierDismissible: false,
        builder: (context) {
          return WillPopScope(
            onWillPop: () async => false,
            child: AlertDialog(
              backgroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              title: const Text(
                "Update Required",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              content: const Text(
                "A new version of the app is available. Please update to continue using the app.",
              ),
              actions: [
                ElevatedButton(
                  onPressed: () {
                    // print("Navigate to update page");
                    downloadTheApp(link);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: const Text("Update"),
                ),
              ],
            ),
          );
        },
      );
    });
  }

  downloadTheApp(link) async {
    await launchUrl(Uri.parse(link), mode: LaunchMode.externalApplication);
  }
}
