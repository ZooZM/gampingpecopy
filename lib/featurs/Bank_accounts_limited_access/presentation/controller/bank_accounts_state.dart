

import '../../data/models/bank_account.dart';

abstract class BanksScreenState {}

class GetBanksInitial extends BanksScreenState {}

class GetBanksDataLoading extends BanksScreenState {}

class GetBanksDataSuccess extends BanksScreenState {
  final List<BankAccount> banks;
  GetBanksDataSuccess(this.banks);
}

class GetBanksDataError extends BanksScreenState {
  final String message;
  final List<String> errors;

  GetBanksDataError(this.message, this.errors);
}
