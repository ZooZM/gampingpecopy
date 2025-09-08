import 'dart:async';

import 'package:barcode_scan2/barcode_scan2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:gamingpe/widgeta/contex.dart';

import '../../../../../bases/base_state/base_cubit_state.dart';


import '../../../../create_bank_acc/data/model/craete_bank_acc_req.dart';
import '../../../../create_bank_acc/domain/use_case/create_acc_use_case.dart';

import '../../../data/models/find_by_vendor_model.dart';
import '../../../data/models/stop_acc_res_model.dart';

import '../../componant/account_added_bottom_sheet.dart';
import '../../componant/add_account_bottom_sheet.dart';

import '../../domain/model/stop_req_model.dart';
import '../../domain/use_case/stop_use_case.dart';

part 'accounts_state.dart';

class AccountsCubit extends Cubit<AccountsState> {
  // BaseState
  final GetAllFindByVendorOrAgentUseCase getAllFindByVendorOrAgentUseCase;
  final StopUseCase stopUseCase;
  final UpdateBankAccUseCase updateBankAccUseCase;

  AccountsCubit(
      this.getAllFindByVendorOrAgentUseCase,
      this.stopUseCase,
      this.updateBankAccUseCase,
      ) : super(AccountsInitial()) {
    deleteQrCode();
    getAllFindByVendorOrAgent();
    print(' State -- $state');
  }

  String? selectedStatus;

  void reset() => emit(AccountsInitial());

  void addNewAccount(BuildContext context) {
    deleteQrCode();
    showAddBankAccountBottomSheet(context);
  }

  void deleteQrCode() {
    qrData = '';
    qrList = [];
  }

  void deleteOneOfQrCode(int index) {
    emit(AccountsInitial());
    qrList?.removeAt(index);
    print('Length :: ${qrList?.length}');
    emit(QrCodeScannedState(qrData, qrList ?? []));
  }

  List<Map<String, dynamic>>? qrsListForAddBackend = [];
  String qrData = '';

  List<Qr>? qrList = [];

  Future<void> scanQrCode(BuildContext context) async {
    try {
      final result = await BarcodeScanner.scan();
      if (result.type == ResultType.Barcode) {
        qrData = result.rawContent;
        qrList ??= [];
        qrList!.add(Qr(
          name: "QR ${qrList!.length}",
          url: result.rawContent,
        ));

        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Scanned: ${result.rawContent}')),
          );
        }
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $e')),
        );
      }
    }

    if (!isClosed) {
      emit(QrCodeScannedState(qrData, qrList!));
      getAllFindByVendorOrAgent();
    }
  }

  List<Map<String, dynamic>> generateQrListToBackEnd(List<Qr> list) {
    return list.map((qr) => qr.toJson()).toList();
  }


  GetFindByVendorOrAgentModel ? getFindByVendorOrAgentMode ;
  Future<void> updateBankData(id,{
    required List<Qr> qrs,
  })async{
    final createBankAccountReq = CreateBankAccountReq(
            qrList: qrs,
            bankId: id,
          );
    //UpdateBankStateLoading
    emit(UpdateBankStateLoading(
      accountNumbers: const [],
      selectedAccount: '',
    ));
    final res = await updateBankAccUseCase.call(req: createBankAccountReq);
    print('________ $res _________ ');
    res.whenOrNull(
      success: (data) async {

        moveBack(ConText.context!);
        await getAllFindByVendorOrAgent();
      },
      error: (message, errorList) {
        emit(GetAllFindByVendorOrAgentError(error: message));
      },
    );



  }
  // Future<void> updateBankData(
  //     id, {
  //       required BuildContext context,
  //       required List<Qr> qrList,
  //     }) async {
  //   try {
  //     print('Final QR list to backend: ${qrList.map((e) => e.toJson()).toList()}');
  //
  //     final createBankAccountReq = CreateBankAccountReq(
  //       qrList: qrList,
  //       bankId: id,
  //     );
  //
  //     final res = await updateBankAccUseCase.call(req: createBankAccountReq);
  //
  //     res.whenOrNull(
  //       success: (data) {
  //         print('Update Bank Data Success: $data');
  //         // Seems like you wanted to call stopBankStatus with something here but it's incomplete
  //         // I kept your call with placeholders — please fix as needed:
  //         // sl<AccountsCubit>().stopBankStatus( getFindByVendorOrAgentMode , '');
  //       },
  //       error: (message, errorList) {
  //         showOneContextSnackBar(context, 'Error: $message');
  //         if (!isClosed) {
  //           emit(GetAllFindByVendorOrAgentError(error: message));
  //         }
  //       },
  //     );
  //   } catch (e) {
  //     log('error: $e');
  //     showOneContextSnackBar(context, 'Error: $e');
  //     if (!isClosed) {
  //       emit(GetAllFindByVendorOrAgentError(error: e.toString()));
  //     }
  //   }
  // }

  Future<void> getAllFindByVendorOrAgent() async {
    statusList.clear();
    selectedStatus = null;
    emit(AccountLoadingState());
    final result = await getAllFindByVendorOrAgentUseCase();
     if (isClosed) return;

    result.whenOrNull(
      success: (data) {
        if (isClosed) return;
        getFindByVendorOrAgentModel = data;
        emit(GetAllFindByVendorOrAgentLoaded(data));
      },
      error: (message, errorList) {
        if (isClosed) return;
        emit(GetAllFindByVendorOrAgentError(error: message));
      },
    );
  }

  void continueAddAcc(BuildContext context) {
    Navigator.of(context).pop();
    Future.delayed(const Duration(seconds: 1));
    showAccountAddedBottomSheet(context);
  }

  List<GetFindByVendorOrAgentModel>? getFindByVendorOrAgentModel;

  Set<String> statusList = {};

  void getAllStatus() {
    for (int i = 0; i < getFindByVendorOrAgentModel!.length; i++) {
      String status = getFindByVendorOrAgentModel![i].status.toString();
      String displayStatus;
      if (status == '3') {
        displayStatus = 'Live';
      } else if (status == '8') {
        displayStatus = 'Processing';
      } else {
        displayStatus = 'Stop';
      }
      statusList.add(displayStatus);
      print('##### $displayStatus');
    }
    emit(GetStatusListState(statusList.toList()));
  }

  void selectStatus({required String value, required BuildContext context}) {
    selectedStatus = value;
    filterDataByStatus();
    Navigator.pop(context);
  }

  void filterDataByStatus() {
    if (selectedStatus != null) {
      final filteredData = getFindByVendorOrAgentModel?.where((model) {
        String status = model.status.toString();
        print('status@ : $status');
        if (selectedStatus == 'Live' && status == '3') return true;
        if (selectedStatus == 'Processing' && status == '8') return true;
        if (selectedStatus == 'Stop' && status != '3' && status != '8') return true;
        return false;
      }).toList();

      print('Filtered List data length : ${filteredData?.length}');
      emit(GetAllFindByVendorOrAgentLoaded(filteredData!));
    } else {
      emit(GetAllFindByVendorOrAgentLoaded(getFindByVendorOrAgentModel!));
    }
  }

  final TextEditingController noteController = TextEditingController();
  final FocusNode noteFocusNode = FocusNode();
  final GlobalKey<FormState> noteFormKey = GlobalKey<FormState>();

  void validateNote(GetFindByVendorOrAgentModel model) {
    if (noteFormKey.currentState!.validate()) {
       submitNote(model);
    } else {
      emit(ValidateFormError(errorMessage: 'Error Note '));
    }
  }

  Future<void> submitNote(GetFindByVendorOrAgentModel model) async {
    final note = noteController.text;
    if (isClosed) return;

    emit(StopAccountLoadingState());

    await stopBankStatus(model, note);
    if (isClosed) return;
    moveBack(ConText.context!);

  }

  StopAccResModel? stopAccResModel;

  Future<void> stopBankStatus(GetFindByVendorOrAgentModel model, String note) async {
    try {
      emit(StopAccountLoadingState());

      final StopAccountStatusReq stopAccountStatusReq = StopAccountStatusReq(
        isActive: model.displayStopButtonBasedOnStatus ? false : true,
        name: model.name ?? ' ',
        remark: model.displayStopButtonBasedOnStatus ? '$note ' : "The vendor made it live.",
        status: model.displayStopButtonBasedOnStatus ? 4 : 3,
        channel: model.channel,
        bankName: model.bankId.name,
        vendorName: model.vendorId.name,
        number: model.number,
        isLive: model.displayStopButtonBasedOnStatus ? false : true,
        upiId: model.upiId,
        freezeAmount: '',
      );

      final result = await stopUseCase.call(id: model.id, stopAccountStatusReq: stopAccountStatusReq);

      result.whenOrNull(
        success: (data) async {
          noteController.clear();
          moveBack(ConText.context!);
          showSnackBar();
          await getAllFindByVendorOrAgent();
        },
        error: (message, errorList) {
          noteController.clear();
          emit(StopAccountErrorState(message));
        },
      );
    } catch (e) {
      // Consider logging or handling this error
    }
  }

  void showSnackBar() {
    ScaffoldMessenger.of(ConText.context!).showSnackBar(
      const SnackBar(
        content: Text(
          'Account status updated successfully!',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.green,
      ),
    );
  }

  void moveBack(BuildContext context, {int? tabIndex}) {
    Future.microtask(() {
      if (Navigator.of(context).canPop()) {
        Navigator.of(context).pop(tabIndex);
      }
    });
  }

  @override
  Future<void> close() {
    statusList.clear();
    selectedStatus = null;
    return super.close();
  }
}
