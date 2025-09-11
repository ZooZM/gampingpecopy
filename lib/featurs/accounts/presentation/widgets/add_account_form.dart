import 'dart:developer';

import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gamingpe/common/AppColors.dart';
import 'package:gamingpe/core/util/app_consts.dart';
import 'package:gamingpe/core/util/validator.dart';
import 'package:gamingpe/featurs/accounts/data/models/find_by_vendor_model.dart';
import 'package:gamingpe/featurs/accounts/presentation/manager/accounts_cubit/accounts_cubit.dart';
import 'package:gamingpe/featurs/accounts/presentation/manager/agent_cubit/agent_cubit.dart';
import 'package:gamingpe/featurs/accounts/presentation/manager/banks_names/banks_names_cubit.dart';
import 'package:gamingpe/featurs/accounts/presentation/widgets/text_field_item.dart';
import 'package:gamingpe/featurs/create_bank_acc/cubit/create_bank_acc_cubit.dart';
import 'package:gamingpe/featurs/create_bank_acc/cubit/create_bank_acc_state.dart';
import 'package:gamingpe/featurs/create_bank_acc/data/model/bank_name_model.dart';
import 'package:gamingpe/featurs/create_bank_acc/data/model/get_all_agents_model.dart';
import 'package:gamingpe/featurs/create_bank_acc/widget/add_more_details_dialog.dart';
import 'package:gamingpe/featurs/create_bank_acc/widget/custom_drop_down.dart';
import 'package:gamingpe/featurs/create_bank_acc/widget/custom_text_field.dart';
import 'package:gamingpe/featurs/home/presentation/manager/home_cubit.dart';
import 'package:gamingpe/injection_contanier.dart';
import 'package:gamingpe/route/paths.dart';
import 'package:gamingpe/widgeta/custom_button.dart';
import 'package:qr_flutter/qr_flutter.dart';

class AddAccountForm extends StatelessWidget {
  AddAccountForm({
    super.key,
    required this.otpAccessController,
    required this.trxnPasswordController,
    required this.passwordController,
    required this.usernameController,
    required this.loginIdController,
    required this.mobilNumberController,
    required this.otpAccessFocusNode,
    required this.trxnPasswordFocusNode,
    required this.passwordFocusNode,
    required this.usernameFocusNode,
    required this.loginIdFocusNode,

    required this.formKey,
    required this.bankAccountNameController,
    required this.accountNumberController,
    required this.upiIdController,
    required this.ifscController,
    required this.limitController,
    required this.bankNameFocusNode,
    required this.accountNumberFocusNode,
    required this.accountNameFocusNode,
    required this.mobilNumberFocusNode,
    required this.ifscFocusNode,
    required this.limitFocusNode,
  });
  final TextEditingController bankAccountNameController;
  final TextEditingController accountNumberController;
  final TextEditingController upiIdController;
  final TextEditingController ifscController;
  final TextEditingController limitController;
  final TextEditingController otpAccessController;
  final TextEditingController trxnPasswordController;
  final TextEditingController passwordController;
  final TextEditingController usernameController;
  final TextEditingController loginIdController;
  final TextEditingController mobilNumberController;

  final FocusNode bankNameFocusNode;
  final FocusNode accountNumberFocusNode;
  final FocusNode accountNameFocusNode;
  final FocusNode mobilNumberFocusNode;
  final FocusNode ifscFocusNode;
  final FocusNode limitFocusNode;

  final FocusNode otpAccessFocusNode;
  final FocusNode trxnPasswordFocusNode;
  final FocusNode passwordFocusNode;
  final FocusNode usernameFocusNode;
  final FocusNode loginIdFocusNode;
  final GlobalKey<FormState> formKey;
  bool isBanksFetched =
      false; // add this at the top before showModalBottomSheet

  BankNameModel? dropdownValue;
  GetAllAgent? agentDropDownValue;
  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: ListView(
          physics: const NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          children: [
            K.sizedBoxH20,
            Text(
              'Bank Name',
              style: TextStyle(color: Colors.grey, fontSize: 12.sp),
            ),

            BlocBuilder<BanksNamesCubit, BanksNamesState>(
              builder: (context, state) {
                final cubit = context.read<BanksNamesCubit>();

                if (state is GetBankNamesLoading) {
                  return const Center(child: CircularProgressIndicator());
                } else if (state is GetBankNamesLoadedSuccess ||
                    state is SelectBankName) {
                  return CustomDropdown<BankNameModel>(
                    items: cubit.bankNameModel ?? [],
                    selectedItem: cubit.selectedBank,
                    onChanged: (BankNameModel? newValue) {
                      if (newValue != null) {
                        cubit.selectABank(newValue);
                        dropdownValue = newValue;
                      }
                    },
                    hint: 'Select Bank',
                    itemLabel: (BankNameModel bank) => bank.name,
                  );
                } else if (state is GetBankNamesLoadedError) {
                  return Center(
                    child: Text(
                      'Error: ${state.message}',
                      style: const TextStyle(color: Colors.red),
                    ),
                  );
                } else {
                  return const Center(
                    child: Text(
                      'Please wait...',
                      style: TextStyle(color: Colors.grey),
                    ),
                  );
                }
              },
            ),
            K.sizedBoxH20,
            TextFieldItem(
              label: 'Bank Account Name',
              hint: 'Enter a bank account name',
              controller: bankAccountNameController,
              focusNode: bankNameFocusNode,
            ),

            TextFieldItem(
              label: 'Account Number',
              hint: 'Enter an account number',
              controller: accountNumberController,
              focusNode: accountNumberFocusNode,
            ),

            TextFieldItem(
              label: 'IFSC',
              hint: 'Enter IFSC',
              controller: ifscController,
              focusNode: ifscFocusNode,
            ),

            TextFieldItem(
              label: 'UPI ID',
              hint: 'Enter UPI ID',
              controller: upiIdController,
              focusNode: accountNameFocusNode,
            ),

            TextFieldItem(
              label: 'Limit',
              hint: 'Enter a limit',
              controller: limitController,
              focusNode: limitFocusNode,
            ),

            TextFieldItem(
              label: 'Login ID',
              hint: 'Enter login id',
              controller: loginIdController,
              focusNode: loginIdFocusNode,
            ),

            TextFieldItem(
              label: 'User ID',
              hint: 'Enter user id',
              controller: usernameController,
              focusNode: usernameFocusNode,
            ),

            TextFieldItem(
              label: 'Register mobile number',
              hint: 'Enter Register mobile number',
              controller: mobilNumberController,
              focusNode: mobilNumberFocusNode,
            ),

            TextFieldItem(
              label: 'Password',
              hint: '******',
              controller: passwordController,
              focusNode: passwordFocusNode,
            ),

            BlocBuilder<HomeCubit, HomeState>(
              bloc: sl<HomeCubit>()..getIsAgent(),
              builder: (context, homeState) {
                if (!homeState.isAgent) {
                  return BlocBuilder<GetAllAgentsCubit, GetAllAgentsState>(
                    bloc: context.read<GetAllAgentsCubit>(),
                    builder: (context, state) {
                      if (state is GetAllAgentsLoading) {
                        return const Center(child: CircularProgressIndicator());
                      } else if (state is GetAllAgentsLoadedSuccess &&
                          state.agents.isNotEmpty) {
                        return Column(
                          children: [
                            const SizedBox(height: 20),
                            Text(
                              'Select an agent',
                              style: TextStyle(
                                color: Colors.grey,
                                fontSize: 12.sp,
                              ),
                            ),

                            DropdownButtonFormField<GetAllAgent>(
                              dropdownColor: Colors.white,
                              hint: Text(
                                'Select agent',
                                style: TextStyle(
                                  fontSize: 12.sp,
                                  color: Colors.black,
                                ),
                              ),
                              decoration: InputDecoration(
                                enabledBorder: UnderlineInputBorder(
                                  borderSide: BorderSide(
                                    color: Colors.black.withOpacity(.3),
                                  ),
                                ),
                                focusedBorder: UnderlineInputBorder(
                                  borderSide: BorderSide(
                                    color: Colors.black.withOpacity(.3),
                                  ),
                                ),
                                border: UnderlineInputBorder(
                                  borderSide: BorderSide(
                                    color: Colors.black.withOpacity(.3),
                                  ),
                                ),
                              ),
                              initialValue: agentDropDownValue,
                              onChanged: (GetAllAgent? newValue) {
                                agentDropDownValue = newValue;
                                print(
                                  'Selected agent: ${agentDropDownValue?.username}',
                                );
                              },
                              items: state.agents
                                  .map<DropdownMenuItem<GetAllAgent>>((agent) {
                                    return DropdownMenuItem<GetAllAgent>(
                                      value: agent,
                                      child: Text(
                                        agent.username ?? 'Unknown agent',
                                        style: TextStyle(
                                          fontSize: 12.sp,
                                          color: agentDropDownValue == agent
                                              ? Colors.black
                                              : Colors.black,
                                        ),
                                      ),
                                    );
                                  })
                                  .toList(),
                            ),
                          ],
                        );
                      } else if (state is GetAllAgentsLoadedError) {
                        return Center(
                          child: Text(
                            'Failed to load agents: ${state.errorMessage}',
                            style: const TextStyle(color: Colors.red),
                          ),
                        );
                      } else {
                        // Initial state or fallback UI
                        return Center(
                          child: Padding(
                            padding: const EdgeInsets.all(17.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Text(
                                  'No agents available',
                                  style: TextStyle(
                                    fontSize: 14.sp,
                                    color: Colors.grey[600],
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                const SizedBox(width: 10),
                                ElevatedButton(
                                  onPressed: () {
                                    Navigator.pop(context);
                                    Navigator.pushNamed(
                                      context,
                                      AppPaths.profileScreen,
                                    );
                                  },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.blueAccent,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 20,
                                      vertical: 10,
                                    ),
                                    elevation: 5,
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(
                                        Icons.add_circle_outline,
                                        color: Colors.white,
                                        size: 18.sp,
                                      ),
                                      const SizedBox(width: 8),
                                      Text(
                                        'Add agent',
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 14.sp,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      }
                    },
                  );
                } else {
                  // Return a fallback if `isAgent` is true
                  return Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Center(
                      child: Text(
                        ' ',
                        style: TextStyle(
                          fontSize: 14.sp,
                          color: Colors.black54,
                        ),
                      ),
                    ),
                  );
                }
              },
            ),

            const SizedBox(height: 20),

            Row(
              children: [
                Expanded(
                  child: CustomTextField(
                    hintText: "Transaction password",
                    controller: trxnPasswordController,
                    validator: (p0) => TValidator.normalValidator(
                      p0,
                      hint: " Transaction password",
                    ),
                    focusNode: trxnPasswordFocusNode,
                  ),
                ),
                const SizedBox(width: 5),
                Expanded(
                  child: CustomTextField(
                    hintText: "OTP Access",
                    controller: otpAccessController,
                    validator: (p0) =>
                        TValidator.normalValidator(p0, hint: "OTP Access"),
                    focusNode: otpAccessFocusNode,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            BlocBuilder<AccountsCubit, AccountsState>(
              builder: (context, state) {
                return GestureDetector(
                  onTap: () {
                    context.read<AccountsCubit>().scanQrCode(context);
                  },
                  child: DottedBorder(
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        vertical: 12.h,
                        horizontal: 13.w,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              'Upload QR',
                              style: TextStyle(
                                color: Colors.grey,
                                fontWeight: FontWeight.bold,
                                fontSize: 16.sp,
                                overflow: TextOverflow.ellipsis,
                              ),
                              maxLines: 3,
                            ),
                          ),
                          const Icon(
                            Icons.add_circle_outline,
                            color: Colors.grey,
                            size: 24.0, // Icon size
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
            SizedBox(height: 50.h),
            BlocBuilder<AccountsCubit, AccountsState>(
              builder: (context, state) {
                final cubit = context.watch<AccountsCubit>();
                final qrList = cubit.qrList;
                log('QR List: $qrList');
                print('State is $state');

                if (qrList!.isEmpty) return const SizedBox();
                return Wrap(
                  children: List.generate(qrList.length, (index) {
                    return GestureDetector(
                      onTap: () {
                        context.read<AccountsCubit>().deleteOneOfQrCode(index);
                      },
                      child: Stack(
                        alignment: Alignment.topRight,
                        children: [
                          QrImageView(
                            data: qrList[index].url ?? '',
                            version: QrVersions.auto,
                            size: 70.0,
                            gapless: false,
                          ),
                          Icon(
                            Icons.delete_forever_sharp,
                            color: Colors.red,
                            size: 25.sp,
                          ),
                        ],
                      ),
                    );
                  }),
                );
              },
            ),

            SizedBox(height: 50.h),

            BlocConsumer<CreateBankAccounttCubit, AddBankAccState>(
              listener: (context, state) {},
              builder: (context, state) {
                if (state is CheckQrState) {
                  return const Text(
                    'NOTE: Please Add a QR Code',
                    style: TextStyle(color: Colors.red),
                  );
                }
                return Container();
              },
            ),

            InkWell(
              child: const Text(
                'Add More Details',
                style: TextStyle(color: Colors.blue),
              ),
              onTap: () {
                final cubit = context.read<CreateBankAccounttCubit>();

                showDialog(
                  context: context,
                  builder: (context) {
                    return BlocProvider.value(
                      value: cubit,
                      child: AddDetailsDialog(
                        onSubmit: (keyValueList) {
                          log(
                            "Submitting KeyValue list: ${keyValueList.map((kv) => '${kv.key}: ${kv.value}').toList()}",
                          );
                          cubit.updateKeyValueList(keyValueList);
                        },
                        initialData: cubit.keyValueList,
                      ),
                    );
                  },
                );
              },
            ),
            BlocBuilder<CreateBankAccounttCubit, AddBankAccState>(
              builder: (context, state) {
                log("Rebuilding UI with state: ${state.runtimeType}");

                if (state is AddBankAccWithKeyValuesN) {
                  log(
                    "Displaying keyValueList: ${context.read<CreateBankAccounttCubit>().keyValueList.map((kv) => '${kv.key}: ${kv.value}').join(', ')}",
                  );
                  return Column(
                    children: context
                        .read<CreateBankAccounttCubit>()
                        .keyValueList
                        .map((kv) => Text('${kv.key}: ${kv.value}'))
                        .toList(),
                  );
                } else {
                  return const Text("No Data Found");
                }
              },
            ),

            SizedBox(height: 50.h),
            BlocConsumer<CreateBankAccounttCubit, AddBankAccState>(
              listener: (context, state) {},
              builder: (context, state) {
                return CustomButton(
                  onPressed: () async {
                    print('State : ${state.toString()}');

                    final cubit = context.read<CreateBankAccounttCubit>();
                    final keyValueList =
                        (cubit.state is AddBankAccWithKeyValues)
                        ? (cubit.state as AddBankAccWithKeyValues).keyValueList
                        : <KeyValue>[];

                    context.read<CreateBankAccounttCubit>().validateForm(
                      context: context,
                      formKey: formKey,
                      bankName: dropdownValue?.name ?? '',
                      selectedBankID: dropdownValue?.id ?? '',
                      ifscCode: ifscController.text,
                      bankAccountName: bankAccountNameController.text,
                      number: accountNumberController.text,
                      upiId: upiIdController.text,
                      qrcodeUrl: context
                          .read<AccountsCubit>()
                          .qrData
                          .toString(),
                      dailyLimit: limitController.text,
                      otpAccess: otpAccessController.text,
                      trxnPassword: trxnPasswordController.text,
                      password: passwordController.text,
                      username: usernameController.text,
                      loginId: loginIdController.text,
                      agentId: agentDropDownValue?.id ?? '',
                      mobilNumber: mobilNumberController.text,
                      keyValueList: context
                          .read<CreateBankAccounttCubit>()
                          .keyValueList,
                      qrsList: context.read<AccountsCubit>().qrList ?? [],
                    );
                    print(
                      ' context.read<AccountsCubit>().qrList ${context.read<AccountsCubit>().qrList}',
                    );
                  },
                  bg: AppColors.primaryColorDark,
                  isValid: true,
                  isBorder: true,
                  isLoading: state is CreateBankAccountLoading,
                  text: ' Continue ',
                  height: 60.h,
                  style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                    fontSize: 12.sp,
                  ),
                );
              },
            ),
            BlocConsumer<CreateBankAccounttCubit, AddBankAccState>(
              listener: (context, state) {},
              builder: (context, state) {
                if (state is CreateAccountError) {
                  return Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      '$state ',
                      style: const TextStyle(color: Colors.red, fontSize: 12),
                    ),
                  );
                }
                return Container();
              },
            ),
            SizedBox(height: 100.h),
          ],
        ),
      ),
    );
  }
}
