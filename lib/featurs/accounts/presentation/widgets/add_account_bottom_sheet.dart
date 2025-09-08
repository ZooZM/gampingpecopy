import 'dart:developer';

import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gamingpe/featurs/home/presentation/manager/home_cubit.dart';
import 'package:gamingpe/route/paths.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../../../../common/AppColors.dart';
import '../../../../core/util/app_consts.dart';
import '../../../../core/util/validator.dart';
import '../../../../injection_contanier.dart';
import '../../../../widgeta/custom_button.dart';
import '../../../create_bank_acc/cubit/create_bank_acc_cubit.dart';
import '../../../create_bank_acc/cubit/create_bank_acc_state.dart';
import '../../../create_bank_acc/data/model/bank_name_model.dart';
import '../../../create_bank_acc/data/model/craete_bank_acc_req.dart';
import '../../../create_bank_acc/data/model/get_all_agents_model.dart';
import '../../../create_bank_acc/widget/add_more_details_dialog.dart';
import '../../../create_bank_acc/widget/custom_drop_down.dart';
import '../../../create_bank_acc/widget/custom_text_field.dart';
import '../manager/accounts_cubit/accounts_cubit.dart';
import '../manager/agent_cubit/agent_cubit.dart';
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

  BankNameModel? dropdownValue;
  GetAllAgent? agentDropDownValue;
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
            child: SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.only(
                  bottom: MediaQuery.of(context).viewInsets.bottom,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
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
                    Divider(color: Colors.grey.shade300),
                    Form(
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
                              style: TextStyle(
                                color: Colors.grey,
                                fontSize: 12.sp,
                              ),
                            ),

                            BlocBuilder<BanksNamesCubit, BanksNamesState>(
                              builder: (context, state) {
                                final cubit = context.read<BanksNamesCubit>();

                                if (state is GetBankNamesLoading) {
                                  return const Center(
                                    child: CircularProgressIndicator(),
                                  );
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
                                    itemLabel: (BankNameModel bank) =>
                                        bank.name,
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
                            Text(
                              'Bank Account Name',
                              style: TextStyle(
                                color: Colors.grey,
                                fontSize: 12.sp,
                              ),
                            ),

                            TextFormField(
                              controller: bankAccountNameController,
                              focusNode: bankNameFocusNode,
                              validator: (p0) => TValidator.normalValidator(
                                p0,
                                hint: 'Bank Account Name',
                              ),
                              style: const TextStyle(color: Colors.black),
                              decoration: InputDecoration(
                                hintText: 'Enter a bank account name',
                                hintStyle: TextStyle(
                                  fontSize: 12.sp,
                                  color: Colors.black,
                                ),
                                enabledBorder: UnderlineInputBorder(
                                  borderSide: BorderSide(
                                    color: Colors.black.withOpacity(.3),
                                    width: .5,
                                  ),
                                ),
                                focusedBorder: UnderlineInputBorder(
                                  borderSide: BorderSide(
                                    color: Colors.black.withOpacity(.3),
                                    width: .5,
                                  ),
                                ),
                              ),
                            ),
                            K.sizedBoxH20,
                            Text(
                              'Account Number',
                              style: TextStyle(
                                color: Colors.grey,
                                fontSize: 12.sp,
                              ),
                            ),
                            TextFormField(
                              controller: accountNumberController,
                              focusNode: accountNumberFocusNode,
                              validator: (p0) => TValidator.normalValidator(
                                p0,
                                hint: 'Account Number',
                              ),
                              style: const TextStyle(color: Colors.black),
                              decoration: InputDecoration(
                                hintText: 'Enter an account number',
                                hintStyle: TextStyle(
                                  fontSize: 12.sp,
                                  color: Colors.black,
                                ),
                                enabledBorder: UnderlineInputBorder(
                                  borderSide: BorderSide(
                                    color: Colors.black.withOpacity(.3),
                                    width: .5,
                                  ),
                                ),
                                focusedBorder: UnderlineInputBorder(
                                  borderSide: BorderSide(
                                    color: Colors.black.withOpacity(.3),
                                    width: .5,
                                  ),
                                ),
                              ),
                            ),
                            K.sizedBoxH20,
                            Text(
                              ' IFSC',
                              style: TextStyle(
                                color: Colors.grey,
                                fontSize: 12.sp,
                              ),
                            ),

                            TextFormField(
                              controller: ifscController,
                              focusNode: ifscFocusNode,
                              validator: (p0) =>
                                  TValidator.normalValidator(p0, hint: 'IFSC '),
                              style: const TextStyle(color: Colors.black),
                              decoration: InputDecoration(
                                hintText: 'Enter IFSC ',
                                hintStyle: TextStyle(
                                  fontSize: 12.sp,
                                  color: Colors.black,
                                ),
                                enabledBorder: UnderlineInputBorder(
                                  borderSide: BorderSide(
                                    color: Colors.black.withOpacity(.3),
                                    width: .5,
                                  ),
                                ),
                                focusedBorder: UnderlineInputBorder(
                                  borderSide: BorderSide(
                                    color: Colors.black.withOpacity(.3),
                                    width: .5,
                                  ),
                                ),
                              ),
                            ),
                            K.sizedBoxH20,

                            Text(
                              'UPI ID',
                              style: TextStyle(
                                color: Colors.grey,
                                fontSize: 12.sp,
                              ),
                            ),
                            TextFormField(
                              controller: upiIdController,
                              focusNode: accountNameFocusNode,
                              validator: (p0) => TValidator.normalValidator(
                                p0,
                                hint: 'UPI ID',
                              ),
                              style: const TextStyle(color: Colors.black),
                              decoration: InputDecoration(
                                hintText: 'Enter UPI ID',
                                hintStyle: TextStyle(
                                  fontSize: 12.sp,
                                  color: Colors.black,
                                ),
                                enabledBorder: UnderlineInputBorder(
                                  borderSide: BorderSide(
                                    color: Colors.black.withOpacity(.3),
                                    width: .5,
                                  ),
                                ),
                                focusedBorder: UnderlineInputBorder(
                                  borderSide: BorderSide(
                                    color: Colors.black.withOpacity(.3),
                                    width: .5,
                                  ),
                                ),
                              ),
                            ),
                            K.sizedBoxH20,

                            Text(
                              'Limit',
                              style: TextStyle(
                                color: Colors.grey,
                                fontSize: 12.sp,
                              ),
                            ),
                            TextFormField(
                              controller: limitController,
                              focusNode: limitFocusNode,
                              validator: (p0) =>
                                  TValidator.normalValidator(p0, hint: 'Limit'),
                              style: const TextStyle(color: Colors.black),
                              decoration: InputDecoration(
                                hintText: 'Enter a limit',
                                hintStyle: TextStyle(
                                  fontSize: 12.sp,
                                  color: Colors.black,
                                ),
                                enabledBorder: UnderlineInputBorder(
                                  borderSide: BorderSide(
                                    color: Colors.black.withOpacity(.3),
                                    width: .5,
                                  ),
                                ),
                                focusedBorder: UnderlineInputBorder(
                                  borderSide: BorderSide(
                                    color: Colors.black.withOpacity(.3),
                                    width: .5,
                                  ),
                                ),
                              ),
                            ),
                            K.sizedBoxH20,
                            Text(
                              'Login ID',
                              style: TextStyle(
                                color: Colors.grey,
                                fontSize: 12.sp,
                              ),
                            ),
                            TextFormField(
                              controller: loginIdController,
                              focusNode: loginIdFocusNode,
                              validator: (p0) => TValidator.normalValidator(
                                p0,
                                hint: 'Login ID ',
                              ),
                              style: const TextStyle(color: Colors.black),
                              decoration: InputDecoration(
                                hintText: 'Enter login id ',
                                hintStyle: TextStyle(
                                  fontSize: 12.sp,
                                  color: Colors.black,
                                ),
                                enabledBorder: UnderlineInputBorder(
                                  borderSide: BorderSide(
                                    color: Colors.black.withOpacity(.3),
                                    width: .5,
                                  ),
                                ),
                                focusedBorder: UnderlineInputBorder(
                                  borderSide: BorderSide(
                                    color: Colors.black.withOpacity(.3),
                                    width: .5,
                                  ),
                                ),
                              ),
                            ),

                            const SizedBox(height: 20),

                            Text(
                              "User ID",
                              style: TextStyle(
                                color: Colors.grey,
                                fontSize: 12.sp,
                              ),
                            ),
                            TextFormField(
                              controller: usernameController,
                              focusNode: usernameFocusNode,
                              validator: (p0) => TValidator.normalValidator(
                                p0,
                                hint: "User ID",
                              ),
                              style: const TextStyle(color: Colors.black),
                              decoration: InputDecoration(
                                hintText: 'Enter user id ',
                                hintStyle: TextStyle(
                                  fontSize: 12.sp,
                                  color: Colors.black,
                                ),
                                enabledBorder: UnderlineInputBorder(
                                  borderSide: BorderSide(
                                    color: Colors.black.withOpacity(.3),
                                    width: .5,
                                  ),
                                ),
                                focusedBorder: UnderlineInputBorder(
                                  borderSide: BorderSide(
                                    color: Colors.black.withOpacity(.3),
                                    width: .5,
                                  ),
                                ),
                              ),
                            ),

                            const SizedBox(height: 20),

                            Text(
                              "Register mobile number",
                              style: TextStyle(
                                color: Colors.grey,
                                fontSize: 12.sp,
                              ),
                            ),
                            TextFormField(
                              controller: mobilNumberController,
                              focusNode: mobilNumberFocusNode,
                              validator: (p0) => TValidator.normalValidator(
                                p0,
                                hint: "Register mobile number",
                              ),
                              style: const TextStyle(color: Colors.black),
                              decoration: InputDecoration(
                                hintText: 'Enter Register mobile number ',
                                hintStyle: TextStyle(
                                  fontSize: 12.sp,
                                  color: Colors.black,
                                ),
                                enabledBorder: UnderlineInputBorder(
                                  borderSide: BorderSide(
                                    color: Colors.black.withOpacity(.3),
                                    width: .5,
                                  ),
                                ),
                                focusedBorder: UnderlineInputBorder(
                                  borderSide: BorderSide(
                                    color: Colors.black.withOpacity(.3),
                                    width: .5,
                                  ),
                                ),
                              ),
                            ),

                            const SizedBox(height: 20),
                            Text(
                              "Password",
                              style: TextStyle(
                                color: Colors.grey,
                                fontSize: 12.sp,
                              ),
                            ),
                            TextFormField(
                              controller: passwordController,
                              focusNode: passwordFocusNode,
                              validator: (p0) => TValidator.normalValidator(
                                p0,
                                hint: "Password",
                              ),
                              style: const TextStyle(color: Colors.black),
                              decoration: InputDecoration(
                                hintText: '****** ',
                                hintStyle: TextStyle(
                                  fontSize: 12.sp,
                                  color: Colors.black,
                                ),
                                enabledBorder: UnderlineInputBorder(
                                  borderSide: BorderSide(
                                    color: Colors.black.withOpacity(.3),
                                    width: .5,
                                  ),
                                ),
                                focusedBorder: UnderlineInputBorder(
                                  borderSide: BorderSide(
                                    color: Colors.black.withOpacity(.3),
                                    width: .5,
                                  ),
                                ),
                              ),
                            ),
                            BlocBuilder<HomeCubit, HomeState>(
                              bloc: sl<HomeCubit>()..getIsAgent(),
                              builder: (context, homeState) {
                                if (!homeState.isAgent) {
                                  return BlocBuilder<
                                    GetAllAgentsCubit,
                                    GetAllAgentsState
                                  >(
                                    bloc: context.read<GetAllAgentsCubit>(),
                                    builder: (context, state) {
                                      if (state is GetAllAgentsLoading) {
                                        return const Center(
                                          child: CircularProgressIndicator(),
                                        );
                                      } else if (state
                                              is GetAllAgentsLoadedSuccess &&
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

                                            DropdownButtonFormField<
                                              GetAllAgent
                                            >(
                                              dropdownColor: Colors.white,
                                              hint: Text(
                                                'Select agent',
                                                style: TextStyle(
                                                  fontSize: 12.sp,
                                                  color: Colors.black,
                                                ),
                                              ),
                                              decoration: InputDecoration(
                                                enabledBorder:
                                                    UnderlineInputBorder(
                                                      borderSide: BorderSide(
                                                        color: Colors.black
                                                            .withOpacity(.3),
                                                      ),
                                                    ),
                                                focusedBorder:
                                                    UnderlineInputBorder(
                                                      borderSide: BorderSide(
                                                        color: Colors.black
                                                            .withOpacity(.3),
                                                      ),
                                                    ),
                                                border: UnderlineInputBorder(
                                                  borderSide: BorderSide(
                                                    color: Colors.black
                                                        .withOpacity(.3),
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
                                                  .map<
                                                    DropdownMenuItem<
                                                      GetAllAgent
                                                    >
                                                  >((agent) {
                                                    return DropdownMenuItem<
                                                      GetAllAgent
                                                    >(
                                                      value: agent,
                                                      child: Text(
                                                        agent.username ??
                                                            'Unknown agent',
                                                        style: TextStyle(
                                                          fontSize: 12.sp,
                                                          color:
                                                              agentDropDownValue ==
                                                                  agent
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
                                      } else if (state
                                          is GetAllAgentsLoadedError) {
                                        return Center(
                                          child: Text(
                                            'Failed to load agents: ${state.errorMessage}',
                                            style: const TextStyle(
                                              color: Colors.red,
                                            ),
                                          ),
                                        );
                                      } else {
                                        // Initial state or fallback UI
                                        return Center(
                                          child: Padding(
                                            padding: const EdgeInsets.all(17.0),
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.center,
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
                                                    backgroundColor:
                                                        Colors.blueAccent,
                                                    shape: RoundedRectangleBorder(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                            20,
                                                          ),
                                                    ),
                                                    padding:
                                                        const EdgeInsets.symmetric(
                                                          horizontal: 20,
                                                          vertical: 10,
                                                        ),
                                                    elevation: 5,
                                                  ),
                                                  child: Row(
                                                    mainAxisSize:
                                                        MainAxisSize.min,
                                                    children: [
                                                      Icon(
                                                        Icons
                                                            .add_circle_outline,
                                                        color: Colors.white,
                                                        size: 18.sp,
                                                      ),
                                                      const SizedBox(width: 8),
                                                      Text(
                                                        'Add agent',
                                                        style: TextStyle(
                                                          color: Colors.white,
                                                          fontSize: 14.sp,
                                                          fontWeight:
                                                              FontWeight.bold,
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
                                    validator: (p0) =>
                                        TValidator.normalValidator(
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
                                        TValidator.normalValidator(
                                          p0,
                                          hint: "OTP Access",
                                        ),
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
                                    context.read<AccountsCubit>().scanQrCode(
                                      context,
                                    );
                                  },
                                  child: DottedBorder(
                                    child: Container(
                                      padding: EdgeInsets.symmetric(
                                        vertical: 12.h,
                                        horizontal: 13.w,
                                      ),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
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
                                  children: List.generate(qrList.length, (
                                    index,
                                  ) {
                                    return GestureDetector(
                                      onTap: () {
                                        context
                                            .read<AccountsCubit>()
                                            .deleteOneOfQrCode(index);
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

                            BlocConsumer<
                              CreateBankAccounttCubit,
                              AddBankAccState
                            >(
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
                                final cubit = context
                                    .read<CreateBankAccounttCubit>();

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
                                          cubit.updateKeyValueList(
                                            keyValueList,
                                          );
                                        },
                                        initialData: cubit.keyValueList,
                                      ),
                                    );
                                  },
                                );
                              },
                            ),
                            BlocBuilder<
                              CreateBankAccounttCubit,
                              AddBankAccState
                            >(
                              builder: (context, state) {
                                log(
                                  "Rebuilding UI with state: ${state.runtimeType}",
                                );

                                if (state is AddBankAccWithKeyValuesN) {
                                  log(
                                    "Displaying keyValueList: ${context.read<CreateBankAccounttCubit>().keyValueList.map((kv) => '${kv.key}: ${kv.value}').join(', ')}",
                                  );
                                  return Column(
                                    children: context
                                        .read<CreateBankAccounttCubit>()
                                        .keyValueList
                                        .map(
                                          (kv) =>
                                              Text('${kv.key}: ${kv.value}'),
                                        )
                                        .toList(),
                                  );
                                } else {
                                  return const Text("No Data Found");
                                }
                              },
                            ),

                            SizedBox(height: 50.h),
                            BlocConsumer<
                              CreateBankAccounttCubit,
                              AddBankAccState
                            >(
                              listener: (context, state) {},
                              builder: (context, state) {
                                return CustomButton(
                                  onPressed: () async {
                                    print('State : ${state.toString()}');

                                    final cubit = context
                                        .read<CreateBankAccounttCubit>();
                                    final keyValueList =
                                        (cubit.state is AddBankAccWithKeyValues)
                                        ? (cubit.state
                                                  as AddBankAccWithKeyValues)
                                              .keyValueList
                                        : <KeyValue>[];

                                    context
                                        .read<CreateBankAccounttCubit>()
                                        .validateForm(
                                          context: context,
                                          formKey: formKey,
                                          bankName: dropdownValue?.name ?? '',
                                          selectedBankID:
                                              dropdownValue?.id ?? '',
                                          ifscCode: ifscController.text,
                                          bankAccountName:
                                              bankAccountNameController.text,
                                          number: accountNumberController.text,
                                          upiId: upiIdController.text,
                                          qrcodeUrl: context
                                              .read<AccountsCubit>()
                                              .qrData
                                              .toString(),
                                          dailyLimit: limitController.text,
                                          otpAccess: otpAccessController.text,
                                          trxnPassword:
                                              trxnPasswordController.text,
                                          password: passwordController.text,
                                          username: usernameController.text,
                                          loginId: loginIdController.text,
                                          agentId: agentDropDownValue?.id ?? '',
                                          mobilNumber:
                                              mobilNumberController.text,
                                          keyValueList: context
                                              .read<CreateBankAccounttCubit>()
                                              .keyValueList,
                                          qrsList:
                                              context
                                                  .read<AccountsCubit>()
                                                  .qrList ??
                                              [],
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
                                  style: Theme.of(context).textTheme.bodyMedium!
                                      .copyWith(
                                        fontWeight: FontWeight.w600,
                                        color: Colors.white,
                                        fontSize: 12.sp,
                                      ),
                                );
                              },
                            ),
                            BlocConsumer<
                              CreateBankAccounttCubit,
                              AddBankAccState
                            >(
                              listener: (context, state) {},
                              builder: (context, state) {
                                if (state is CreateAccountError) {
                                  return Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Text(
                                      '$state ',
                                      style: const TextStyle(
                                        color: Colors.red,
                                        fontSize: 12,
                                      ),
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
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      );
    },
  );
}
