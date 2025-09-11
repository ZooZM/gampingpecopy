import 'dart:developer';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../common/AppColors.dart';
import '../../../../widgeta/custom_button.dart';
import '../widgets/account_card_item.dart';
import '../manager/accounts_cubit/accounts_cubit.dart';

class AccountsScreen extends StatefulWidget {
  const AccountsScreen({super.key});

  @override
  State<AccountsScreen> createState() => _AccountsScreenState();
}

class _AccountsScreenState extends State<AccountsScreen> {
  @override
  void initState() {
    super.initState();
    context.read<AccountsCubit>().getAllFindByVendorOrAgent();
  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      color: Colors.white,
      onRefresh: () async {
        await context.read<AccountsCubit>().getAllFindByVendorOrAgent();
      },
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            _buildHeader(context),
            SizedBox(height: 10.h),
            BlocBuilder<AccountsCubit, AccountsState>(
              builder: (context, state) {
                log('Current State: 2 $state');
                if (state is AccountLoadingState) {
                  return const Center(
                    child: CircularProgressIndicator(color: Colors.black),
                  );
                }
                if (state is GetAllFindByVendorOrAgentError) {
                  return Center(
                    child: Column(
                      children: [
                        Text(
                          state.error,
                          style: const TextStyle(color: Colors.red),
                        ),
                        IconButton(
                          onPressed: () {
                            context
                                .read<AccountsCubit>()
                                .getAllFindByVendorOrAgent();
                          },
                          icon: const Icon(Icons.replay_circle_filled_rounded),
                        ),
                      ],
                    ),
                  );
                }

                if (state is GetAllFindByVendorOrAgentLoaded) {
                  final data = state.data;

                  if (data.isEmpty) {
                    return const Center(
                      child: Text(
                        'No data available',
                        style: TextStyle(color: Colors.black),
                      ),
                    );
                  }
                  return Expanded(
                    child: ListView.builder(
                      padding: EdgeInsets.zero,
                      shrinkWrap: true,
                      itemCount: data.length,
                      physics: const ScrollPhysics(),
                      itemBuilder: (context, index) {
                        final account = data[index];
                        return AccountCardItem(
                          accountModel: account,
                          statusLive: account.status ?? 0,
                        );
                      },
                    ),
                  );
                }
                return const Center(child: SizedBox());
              },
            ),
            // const Expanded(child: AccountList()),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(left: 12.0, right: 12, bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.all(Radius.circular(12.sp)),
      ),
      child: Column(
        children: [
          IconButton(
            onPressed: () {
              context.read<AccountsCubit>().getAllFindByVendorOrAgent();
            },
            icon: const Icon(Icons.replay_circle_filled_rounded),
          ),
          Row(
            children: [
              Expanded(
                child: CustomButton(
                  onPressed: () {},
                  bg: AppColors.primaryColorDark,
                  isValid: true,
                  isBorder: true,
                  text: ' ',
                  widget: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Bank Accounts',
                        style: TextStyle(color: Colors.white),
                      ),
                      BlocBuilder<AccountsCubit, AccountsState>(
                        builder: (context, state) {
                          if (state is AccountLoadingState) {
                            return const SizedBox(
                              width: 16,
                              height: 16,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: Colors.white,
                              ),
                            );
                          }
                          final cubit = context.read<AccountsCubit>();
                          final allData = cubit.getFindByVendorOrAgentModel;
                          final selectedStatus = cubit.selectedStatus;

                          final filteredCount = selectedStatus != null
                              ? allData?.where((model) {
                                  final status = model.status.toString();
                                  if (selectedStatus == 'Live' && status == '3')
                                    return true;
                                  if (selectedStatus == 'Processing' &&
                                      status == '8')
                                    return true;
                                  if (selectedStatus == 'Stop' &&
                                      status != '3' &&
                                      status != '8')
                                    return true;
                                  return false;
                                }).length
                              : allData?.length;

                          return Text(
                            '${filteredCount ?? 0} Accounts',
                            style: const TextStyle(color: Colors.white),
                          );
                        },
                      ),
                    ],
                  ),
                  style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                    fontSize: 16.sp,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 20.h),
          InkWell(
            onTap: () => context.read<AccountsCubit>().addNewAccount(context),
            child: DottedBorder(
              child: Container(
                padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 13.w),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Add New Account',
                      style: TextStyle(
                        color: Colors.blue,
                        fontWeight: FontWeight.bold,
                        fontSize: 16.sp,
                      ),
                    ),
                    const Icon(Icons.add_circle_outline, color: Colors.blue),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
