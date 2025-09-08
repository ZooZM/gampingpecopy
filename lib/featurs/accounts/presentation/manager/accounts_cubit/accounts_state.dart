part of 'accounts_cubit.dart';

class AccountsState  extends BaseState{

}

class AccState  extends AccountsState{
  final List<String> accountNumbers;
  final String selectedAccount;

  AccState({required this.accountNumbers, required this.selectedAccount});

  @override
  List<Object?> get props => [accountNumbers, selectedAccount];


}

class QrSubmittedSuccess extends AccountsState {

  QrSubmittedSuccess( );

  @override
  List<Object?> get props => [ ];
}
class UpdateBankStateLoading extends AccountsState {
  final List<String> ?accountNumbers;
  final String ?selectedAccount;

    UpdateBankStateLoading({
      this.accountNumbers,
      this.selectedAccount,
  });

  @override
  List<Object?> get props => [accountNumbers, selectedAccount];
}

class AccountsInitial extends AccountsState {
   AccountsInitial( );
}

class AccountLoadingState extends AccountsState {
  AccountLoadingState( ) ;
}

class QrCodeScannedState extends AccState {
  final String scannedQrCode;
  final List <Qr>qrList;

  QrCodeScannedState(this.scannedQrCode,
      this.qrList
      ) : super(accountNumbers: [], selectedAccount: scannedQrCode);

  QrCodeScannedState copyWith({String? qrData, List<Qr>? qrList}) {
  // QrCodeScannedState copyWith({String? qrData, List<String>? qrList}) {
    return QrCodeScannedState(qrData ?? scannedQrCode, qrList ?? this.qrList);
  }

  @override
  List<Object?> get props => [scannedQrCode, qrList];
}

class AccountLoadedState extends AccState {
  @override
  final List<String> accountNumbers;
  @override
  final String selectedAccount;

  AccountLoadedState(this.accountNumbers, this.selectedAccount) : super(accountNumbers: accountNumbers, selectedAccount: selectedAccount);

  @override
  List<Object?> get props => [accountNumbers, selectedAccount];
}


class StopAccountLoadingState extends AccState {
  StopAccountLoadingState() : super(accountNumbers: [], selectedAccount: "");
}
class StopAccountLoadedState extends AccState {
  StopAccountLoadedState() : super(accountNumbers: [], selectedAccount: "");
}



class ValidateFormError extends AccState {
  final String errorMessage;
  ValidateFormError({required this. errorMessage}) : super(accountNumbers: [], selectedAccount: "");
}
class StopAccountErrorState extends AccState {
  final String errorMessage;

  StopAccountErrorState(this.errorMessage) : super(accountNumbers: [], selectedAccount: "");
}

class AccountErrorState extends AccState {
  final String errorMessage;

  AccountErrorState(this.errorMessage) : super(accountNumbers: [], selectedAccount: "");
}

class AccountAddedState extends AccState {
  AccountAddedState(List<String> accountNumbers) : super(accountNumbers: accountNumbers, selectedAccount: "");

  @override
  List<Object?> get props => [accountNumbers];
}



class GetAllFindByVendorOrAgentLoaded extends AccState {
  final dynamic data;
  // final List<GetFindByVendorOrAgentModel> data;

  GetAllFindByVendorOrAgentLoaded(this.data)
      : super(accountNumbers: [], selectedAccount: "");

  @override
  List<Object?> get props =>  data;
  // List<Object?> get props => [data];
}



class GetAllFindByVendorOrAgentError extends AccountsState {
  final String error;

  GetAllFindByVendorOrAgentError({required this.error});
  @override
  List<Object?> get props => [error];
}

class GetStatusListState extends AccState {
  final List<dynamic> data;

  GetStatusListState(this.data)
      : super(accountNumbers: [], selectedAccount: "");

  @override
  List<Object?> get props => [data];
}
