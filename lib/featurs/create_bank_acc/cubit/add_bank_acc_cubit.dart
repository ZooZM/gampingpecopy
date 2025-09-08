import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../accounts/presentation/manager/accounts_cubit/accounts_cubit.dart';

class AddBankAccCubit extends Cubit<AccountsState> {
  //BaseState

  PageController pageController = PageController();
  int currentPage = 0;
  final accountNumberController = TextEditingController();
  final bankIbanController = TextEditingController();
  final swiftCodeController = TextEditingController();
  final cardAtmController = TextEditingController();
  final cardNumberController = TextEditingController();

  AddBankAccCubit(super.initialState);

  get cubit => throw Exception();

  goToNextPage() {
    pageController.nextPage(
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    );
  }

  onPageChanged(int index) {
    currentPage = index;
  }
}
