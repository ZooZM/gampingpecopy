import 'dart:developer';

import 'package:bloc/bloc.dart';

 import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../create_bank_acc/data/model/bank_name_model.dart';
import '../../../../create_bank_acc/domain/use_case/create_acc_use_case.dart';

part 'banks_names_state.dart'; // Assuming the states are defined in this part file.

class BanksNamesCubit extends Cubit<BanksNamesState> {
  BanksNamesCubit(this.getBanksNamesUseCase) : super(BanksNamesInitial()) {
    getBanksName();
    // selectedBank = null;
  }

  final GetBanksNamesUseCase getBanksNamesUseCase;
  List<BankNameModel>? bankNameModel;
  BankNameModel? selectedBank;

  Future<void> getBanksName() async {
    emit(GetBankNamesLoading());
    final result = await getBanksNamesUseCase();
    log('result : $result');
    result.whenOrNull(
      success: (data) {
        bankNameModel = data;
        log('The Banks names : $data');
        emit(GetBankNamesLoadedSuccess(data));
      },
      error: (message, errorList) {
        log('The Banks names:: error: $message');
        emit(GetBankNamesLoadedError(message));
      },
    );
  }

  void selectABank(BankNameModel bankNameModel) {
    selectedBank = bankNameModel;
    print('Selected bank: ${bankNameModel.id}');
    emit(SelectBankName(bankNameModel));
  }
}
