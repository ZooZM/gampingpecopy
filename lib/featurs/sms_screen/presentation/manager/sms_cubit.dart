import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/model/sms_res_model.dart';
import '../../domain/use_cases/sms_use_case.dart';
part 'sms_state.dart';

class SmsCubit extends Cubit<SmsState> {
  final GetSmsUseCase getSmsUseCase;
  final SendSmsUseCase sendSmsUseCase;

  SmsCubit({required this.getSmsUseCase, required this.sendSmsUseCase})
    : super(SmsInitialState());

  List<SmsResponseModel> smsList = [];
  List<String> phoneList = [];
  String? selectedPhoneNumber;

  getAllSmsData() async {
    emit(SmsLoadingState());

    final result = await getSmsUseCase();
    log('result : $result');

    return result.whenOrNull(
      success: (data) async {
        log('get sms data success: $data');
        smsList = data;
        fetchPhoneNumbersFromApi();
        emit(SmsSuccessState(data));
      },
      error: (message, errorList) {
        log('get sms data error: $message $errorList');
        emit(
          SmsErrorState(errorMessage: message ?? 'An error occurred'),
        ); // Emit error state with message
      },
    );
  }

  // Extract phone numbers from SMS data
  fetchPhoneNumbersFromApi() {
    phoneList.clear();
    smsList.forEach((sms) {
      phoneList.add(sms.phoneNumber);
      print('phoneList : $phoneList');
    });
    emit(GetPhonesListSuccess(phoneList));
  }

  // Load SMS for the selected phone number
  loadSmsData(String selectedPhoneNumber) {
    this.selectedPhoneNumber = selectedPhoneNumber;
    final filteredSms = smsList
        .where((sms) => sms.phoneNumber == selectedPhoneNumber)
        .toList();
    emit(
      SmsDataLoaded(filteredSms),
    ); // Emit the loaded SMS data for the selected number
  }
}
