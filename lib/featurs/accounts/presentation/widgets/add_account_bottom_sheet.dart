import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gamingpe/featurs/accounts/presentation/widgets/add_account_form.dart';

import '../../../../common/AppColors.dart';
import '../../../create_bank_acc/cubit/create_bank_acc_cubit.dart';
import '../../../create_bank_acc/cubit/create_bank_acc_state.dart';
import '../manager/banks_names/banks_names_cubit.dart';

Future<void> showAddBankAccountBottomSheet(
  BuildContext context, {
  void Function()? onRetry,
}) async {
  TextEditingController bankAccountNameController = TextEditingController();
  TextEditingController accountNumberController = TextEditingController();
  TextEditingController upiIdController = TextEditingController();
  TextEditingController ifscController = TextEditingController();
  TextEditingController limitController = TextEditingController();
  final TextEditingController otpAccessController = TextEditingController();
  final TextEditingController trxnPasswordController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController loginIdController = TextEditingController();
  final TextEditingController mobilNumberController = TextEditingController();

  FocusNode bankNameFocusNode = FocusNode();
  FocusNode accountNumberFocusNode = FocusNode();
  FocusNode accountNameFocusNode = FocusNode();
  FocusNode mobilNumberFocusNode = FocusNode();
  FocusNode ifscFocusNode = FocusNode();
  FocusNode limitFocusNode = FocusNode();

  final FocusNode otpAccessFocusNode = FocusNode();
  final FocusNode trxnPasswordFocusNode = FocusNode();
  final FocusNode passwordFocusNode = FocusNode();
  final FocusNode usernameFocusNode = FocusNode();
  final FocusNode loginIdFocusNode = FocusNode();
  final formKey = GlobalKey<FormState>();
  bool isBanksFetched =
      false; // add this at the top before showModalBottomSheet

  await showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    builder: (builder) {
      return BlocBuilder<CreateBankAccounttCubit, AddBankAccState>(
        builder: (context, state) {
          if (!isBanksFetched) {
            isBanksFetched = true;
            final banksNamesCubit = context.read<BanksNamesCubit>();
            banksNamesCubit.selectedBank = null;
            banksNamesCubit.getBanksName();
          }
          return Container(
            width: MediaQuery.of(context).size.width,
            margin: EdgeInsets.only(top: 70.0.h),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                topRight: Radius.circular(25.r),
                topLeft: Radius.circular(25.r),
              ),
            ),
            child: Column(
              children: [
                AppBar(
                  backgroundColor: Colors.white,
                  centerTitle: true,
                  title: Text(
                    'Add Bank Account',
                    style: TextStyle(
                      color: AppColors.primaryColorDark,
                      fontSize: 16.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(25.r),
                    ),
                  ),
                ),
                Expanded(
                  child: SingleChildScrollView(
                    child: Padding(
                      padding: EdgeInsets.only(
                        bottom: MediaQuery.of(context).viewInsets.bottom,
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Divider(color: Colors.grey.shade300),
                          AddAccountForm(
                            otpAccessController: otpAccessController,
                            trxnPasswordController: trxnPasswordController,
                            passwordController: passwordController,
                            usernameController: usernameController,
                            loginIdController: loginIdController,
                            mobilNumberController: mobilNumberController,
                            otpAccessFocusNode: otpAccessFocusNode,
                            trxnPasswordFocusNode: trxnPasswordFocusNode,
                            passwordFocusNode: passwordFocusNode,
                            usernameFocusNode: usernameFocusNode,
                            loginIdFocusNode: loginIdFocusNode,
                            formKey: formKey,
                            bankAccountNameController:
                                bankAccountNameController,
                            accountNumberController: accountNumberController,
                            upiIdController: upiIdController,
                            ifscController: ifscController,
                            limitController: limitController,
                            bankNameFocusNode: bankNameFocusNode,
                            accountNumberFocusNode: accountNumberFocusNode,
                            accountNameFocusNode: accountNameFocusNode,
                            mobilNumberFocusNode: mobilNumberFocusNode,
                            ifscFocusNode: ifscFocusNode,
                            limitFocusNode: limitFocusNode,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      );
    },
  );
}
