part of 'banks_names_cubit.dart';

abstract class BanksNamesState {}

class BanksNamesInitial extends BanksNamesState {}

class GetBankNamesLoading extends BanksNamesState {}

class GetBankNamesLoadedSuccess extends BanksNamesState {
  final List<BankNameModel> bankNames;

  GetBankNamesLoadedSuccess(this.bankNames);
}

class GetBankNamesLoadedError extends BanksNamesState {
  final String message;

  GetBankNamesLoadedError(this.message);
}
class SelectBankName extends BanksNamesState {
  final BankNameModel bankNameModel;
  SelectBankName(this.bankNameModel);
}
