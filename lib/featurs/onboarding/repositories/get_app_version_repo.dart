import 'dart:developer';

import 'package:package_info_plus/package_info_plus.dart';

import '../../../../networking/network_state.dart';

abstract class GetAppVersionRepo {
  Future<NetworkState<Map<String, dynamic>>> getAppVersion();
}

class GetAppVersionRepoImpl implements GetAppVersionRepo {
  GetAppVersionRepoImpl();

  @override
  Future<NetworkState<Map<String, dynamic>>> getAppVersion() async {
    try {
      PackageInfo packageInfo = await PackageInfo.fromPlatform();
      var buildNumber = packageInfo.buildNumber;
      // version = packageInfo.version;
      log(
        "Version Number :: ${packageInfo.version} and Build Number : $buildNumber",
      );
      return NetworkState.success(
        data: {
          'version':
              //  packageInfo.version
              "1.1.16",
          'buildNumber': buildNumber,
        },
      );
    } catch (e) {
      print(e);
      throw Exception(e);
    }
  }
}
