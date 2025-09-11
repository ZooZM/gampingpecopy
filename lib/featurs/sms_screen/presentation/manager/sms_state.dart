part of 'sms_cubit.dart';

@immutable
sealed class SmsState {}

class SmsInitialState extends SmsState {}

class SmsSuccessState extends SmsState {
  final List<SmsResponseModel> data;
  SmsSuccessState(this.data);
}

class SmsErrorState extends SmsState {
  final String errorMessage;
  SmsErrorState({required this.errorMessage});
}

class GetPhonesListSuccess extends SmsState {
  final List<String> phoneList;
  GetPhonesListSuccess(this.phoneList);
}

class SmsDataLoaded extends SmsState {
  final List<SmsResponseModel> smsList;
  SmsDataLoaded(this.smsList);
}

class SmsLoadingState extends SmsState {} // New loading state
