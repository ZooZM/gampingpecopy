import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/models/bank_account.dart';
import '../../domain/use_cases/get_banks.dart';
import 'bank_accounts_state.dart';

class BankAccountCubit extends Cubit<BanksScreenState> {
  final GetBanksUseCase getBanksUseCase;

  BankAccountCubit({required this.getBanksUseCase}) : super(GetBanksInitial()) {
    getBanks();
  }

  List<BankAccount>? res;

  Future<void> getBanks() async {
    emit(GetBanksDataLoading());
    final state = await getBanksUseCase();

    state.whenOrNull(
      success: (data) {
        res = data;
        if (res != null && res!.isNotEmpty) {
          emit(GetBanksDataSuccess(res!));
        } else {
          emit(GetBanksDataError("No banks found", []));
        }
      },
      error: (message, errorList) {
        emit(
          GetBanksDataError(
            message ?? "An unknown error occurred",
            errorList ?? [],
          ),
        );
      },
    );
  }
}
