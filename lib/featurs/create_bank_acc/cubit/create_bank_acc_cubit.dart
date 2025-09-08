import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../injection_contanier.dart';
import '../../accounts/data/models/find_by_vendor_model.dart' as qr;
import '../../accounts/presentaion/manager/accounts_cubit/accounts_cubit.dart';
import '../../accounts/presentaion/manager/agent_cubit/agent_cubit.dart';
import '../../profile/domain/use_case/get_user_data_use_case.dart';
import '../data/model/craete_bank_acc_req.dart';
import '../data/model/get_all_agents_model.dart';
import '../domain/use_case/create_acc_use_case.dart';
import 'create_bank_acc_state.dart';

/// CreateBankAccCubit for handling business logic
class CreateBankAccounttCubit extends Cubit<AddBankAccState> {
  final CreateAccountUseCase createAccountUseCase;
  final GetUserDataUseCase getUserDataUseCase;
  final GetBanksNamesUseCase getBanksNamesUseCase;
  final CreateAnAgentUseCase createAnAgentUseCase;
  final GetAllAgentUseCase getAllAgentUseCase;

  CreateBankAccounttCubit({
    required this.createAccountUseCase,
    required this.getUserDataUseCase,
    required this.getBanksNamesUseCase,
    required this.createAnAgentUseCase,
    required this.getAllAgentUseCase,
  }) : super(const CreateBankAccInitial()) {
    // initialize();
    // getBanksName();
  }

  createAnAgent({
    required GlobalKey<FormState> formKey,
    required String userName,
    required String email,
    required String password,
    required BuildContext context,
  }) async {
    if (formKey.currentState!.validate()) {
      isValidAgentForm.value = true; // Set the form validity
      emit(CreateAnAgentLoading(
        //GetBankNamesLoading

        paymentMethods: state.paymentMethods,
        // teams: state.teams,
        selectedRange: state.selectedRange,
      ));
       await createAnAgentUseCase(
          email: email, userName: userName, password: password);

      var data = await getAllAgentUseCase();
      log('Result from getAllAgentUseCase: $data');
      await sl<GetAllAgentsCubit>().getAllAgentsList();

      emit(CreateAnAgentLoaded(
        data,
      ));

      // sl<CreateBankAccounttCubit>().close();

      Navigator.pop(context);
    } else {
      isValidAgentForm.value = false;
      emit(CreateAnAgentError(
        paymentMethods: state.paymentMethods,
        // teams: state.teams,
        selectedRange: state.selectedRange,
      ));
    }
  }

  // close();

  @override
  void onChange(Change<AddBankAccState> change) {
    // TODO: implement onChange

    print('onChange:: ${change.nextState}');
    super.onChange(change);
  }

  ///[Create An agent]
  final isValidAgentForm = ValueNotifier<bool>(false);


  final List<KeyValue> _keyValueList = [];

  // Getter to access the list
  List<KeyValue> get keyValueList =>  _keyValueList;

  // Method to update the key-value list
  updateKeyValueList(List<KeyValue> newList) {
    // emit(CreateBankAccInitial());
    _keyValueList
      ..clear()
      ..addAll(newList);

    log("Updated keyValueList before emit: ${_keyValueList.map((kv) => '${kv.key}: ${kv.value}').join(', ')}");

    emit(AddBankAccWithKeyValuesN(keyValueList: List.from(_keyValueList)));

    log("State emitted: ${state.runtimeType}");
  }


  /// [Get All Agent]

  List<GetAllAgent>? getAllAgent;

  /// [CreateBankAccount] -
  ///
  final isValid = ValueNotifier<bool>(false);

  void updateQrValidation(String message) {
    emit(const CheckQrState());
  }

  String qrValidation = '';

  Future<void> validateForm(
      {required String bankName,
      required String selectedBankID,
      required String upiId,
      required String ifscCode,
      required String dailyLimit,
      required String qrcodeUrl,
      required String bankAccountName,
      required String number,
      required String otpAccess,
      required String trxnPassword,
      required String password,
      required String username,
      required String loginId,
      required String agentId,
      required String mobilNumber,
      required List<KeyValue> keyValueList,
      required BuildContext context,
      required GlobalKey<FormState> formKey,
      required List<qr.Qr>? qrsList}) async {
    emit(const InitialStateClass());

    if (formKey.currentState == null || !formKey.currentState!.validate()) {
      print('Form is not valid');
      return;
    }

    isValid.value = true;

    await createBankAccount(
        context: context,
        bankName: bankName,
        upiId: upiId,
        ifscCode: ifscCode,
        accName: bankAccountName,
        dailyLimit: dailyLimit,
        qrcodeUrl: qrcodeUrl,
        selectedBankID: selectedBankID,
        number: number,
        otpAccess: otpAccess.toLowerCase() == "true",
        trxnPassword: trxnPassword,
        password: password,
        username: username,
        loginId: loginId,
        agentId: agentId,
        keyValueList: keyValueList,
        mobilNumber: mobilNumber,
      qrList: qrsList ?? [],

      // qrsList: qrsList
    );
  }

  CreateBankAccountReq createBankAccountReq = CreateBankAccountReq();
  ValueNotifier errorMessage = ValueNotifier<String>('');
  Future<void> createBankAccount({
    required String bankName,
    required String accName,
    required String ifscCode,
    required String number,
    required String dailyLimit,
    required String upiId,
    required String qrcodeUrl,
    required String selectedBankID,
    required bool otpAccess,
    required String trxnPassword,
    required String password,
    required String username,
    required String loginId,
    required String mobilNumber,
    required String agentId,
    required List<KeyValue> keyValueList,
    required List<qr.Qr>? qrList,
    required BuildContext context,
  }) async {
    createBankAccountReq = CreateBankAccountReq(
      bankId: selectedBankID,
      name: accName,
      dailyLimit: dailyLimit,
      qrcodeUrl: qrcodeUrl,
      number: number,
      upiId: upiId,
      ifscCode: ifscCode,
      otpAccess: otpAccess,
      trxnPassword: trxnPassword,
      password: password,
      username: username,
      loginId: loginId,
      agentId: agentId,
      registeredPhoneNo: mobilNumber,
      keyValueList: keyValueList,
      qrList: qrList,
    );

    emit(const CreateBankAccountLoading(isLoading: true));

    final result = await createAccountUseCase(createBankAccountReq);
    log('result : $result');

    return result.whenOrNull(
      success: (data) async {

        log('Account creation success: $data');

        context.read<AccountsCubit>().qrData = '';
        keyValueList.clear();

        emit(CreateAccountLoaded(data));

        await context.read<AccountsCubit>().getAllFindByVendorOrAgent();

        sl<AccountsCubit>().continueAddAcc(context);


      },
      error: (message, errorList) {
        log('Account creation error: $message $errorList');

        errorMessage.value = message;

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(message),
            backgroundColor: Colors.red,
          ),
        );

        emit(CreateAccountError(errorMessage.value));
      },
    );
  }

  /// Toggle payment method
  void togglePaymentMethod(String method) {
    final updatedMethods = Map<String, bool>.from(state.paymentMethods!);
    updatedMethods[method] = !(updatedMethods[method] ?? false);
    emit(state.copyWith(paymentMethods: updatedMethods));
  }

  /// Toggle team selection
  // void toggleTeamSelection(String team) {
  //   final currentTeams = List<String>.from(state.teams!);
  //   if (currentTeams.contains(team)) {
  //     currentTeams.remove(team);
  //   } else {
  //     currentTeams.add(team);
  //   }
  //   emit(state.copyWith(teams: currentTeams));
  // }

  /// Update selected range (e.g., radio button selection)
  void updateSelectedRange(int range) {
    emit(state.copyWith(selectedRange: range));
  }

  final List<Map<String, String>> _rows = [];

  List<Map<String, String>> get rows => List.unmodifiable(_rows);
  int x = 0;

  addRow({String name = "", String details = ""}) {
    // _rows.add({'name': name, 'details': details});
    x++;
    print('_rows $x');
    // emit(AddBankAccUpdated(_rows));
  }
}
