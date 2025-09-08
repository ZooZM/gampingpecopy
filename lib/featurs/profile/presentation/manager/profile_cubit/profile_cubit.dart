import 'dart:developer';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gamingpe/featurs/auth/domain/use_cases/get_auth_data.dart';
import 'package:meta/meta.dart';

import '../../../../../bases/base_use_cases/app_version_use_case.dart';

part 'profile_state.dart';

class ProfileCubit extends Cubit<ProfileState> {
  final GetUseNameUseCase getUseNameUseCase;
  final GetAppVersionUseCase getAppVersionUseCase;

  ProfileCubit(this.getUseNameUseCase, this.getAppVersionUseCase)
    : super(ProfileInitial()) {
    getUserName();
    getThePackageInfo();
  }

  String username = '';
  String version = '';
  // String dateOfCreation ='2024-12-27 12:00 ';//1.0.9
  String dateOfCreation = '2025-07-25 7:00 Pm'; //1.0.10

  /// Get the package info
  Future<void> getThePackageInfo() async {
    emit(ProfileInitial());
    try {
      final result = await getAppVersionUseCase.call();

      final data = result.data;

      if (data != null && data is Map<String, dynamic>) {
        // version = '2.2.22';
        version = data['version'];
        log(
          "Version Number: $version and Build Number: ${data['buildNumber']}",
        );
        emit(GetAppVersionSuccess(version: version));
      } else {
        throw Exception('Unexpected result format: $result');
      }
    } catch (e) {
      print('Error in GetAppVersionUseCase: $e');
      emit(GetAppVersionError());
      rethrow;
    }
  }

  Future<void> getUserName() async {
    try {
      print('Calling GetUseNameUseCase...');
      username = await getUseNameUseCase();
      print('GetUserName result: $username');

      emit(GetUserNameSuccess(username: username));
    } catch (error) {
      emit(GetUserNameError(errorMessage: error.toString()));
    }
  }

  @override
  Future<void> close() {
    print('Profile Cubit closed');
    return super.close();
  }
}
