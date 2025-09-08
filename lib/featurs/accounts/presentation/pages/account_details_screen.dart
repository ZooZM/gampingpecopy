import 'dart:developer';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../../../../common/AppColors.dart';
import '../../../../injection_contanier.dart';
import '../../../../widgeta/custom_button.dart';
import '../../data/models/find_by_vendor_model.dart';
import '../componant/add_notes_dialog.dart';
import '../manager/accounts_cubit/accounts_cubit.dart';

class AccountDetailsScreen extends StatelessWidget {
  final GetFindByVendorOrAgentModel accountModel;
  final int statusLive;

  const AccountDetailsScreen({
    super.key,
    required this.accountModel,
    required this.statusLive,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.white,
        title: const Text('Details Screen'),
        centerTitle: false,
        actions: const [],
        leading: GestureDetector(
          onTap: () => Navigator.of(context).pop(),
          child: const Icon(Icons.arrow_back_ios_sharp, size: 20),
        ),
      ),
      backgroundColor: AppColors.bgColor,
      body: Container(
        padding: EdgeInsets.all(20.sp),
        margin: EdgeInsets.only(bottom: 10.h),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: const Color(0xFFFAFAFA),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.2),
              spreadRadius: 2,
              blurRadius: 5,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                padding: EdgeInsets.all(10.sp),
                width: MediaQuery.of(context).size.width,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: Colors.white,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildAccountInfoRow(
                      context,
                      label: 'A/C Name:',
                      value: accountModel.name ?? '',
                      status: statusLive,
                    ),
                    SizedBox(height: 5.h),
                    _buildRichText(
                      'A/C No. :',
                      accountModel.number ?? '',
                      context,
                    ),
                    SizedBox(height: 5.h),
                    _buildRichText(
                      'Bank Name:',
                      accountModel.bankId.name ?? '',
                      context,
                    ),
                    SizedBox(height: 5.h),
                    _buildRichText(
                      'Remark :',
                      accountModel.remark ?? '_',
                      context,
                    ),
                    SizedBox(height: 5.h),
                    _buildRichText(
                      'Login ID :',
                      accountModel.loginId ?? 'N/A',
                      context,
                    ),
                    SizedBox(height: 5.h),
                    _buildRichText(
                      'Username :',
                      accountModel.username ?? 'N/A',
                      context,
                    ),
                    SizedBox(height: 5.h),
                    _buildRichText(
                      'Password :',
                      accountModel.password ?? 'N/A',
                      context,
                    ),
                    SizedBox(height: 5.h),
                    _buildRichText(
                      'Trxn Password :',
                      accountModel.trxnPassword ?? 'N/A',
                      context,
                    ),
                    SizedBox(height: 5.h),
                    SizedBox(height: 5.h),
                    _buildRichText(
                      'IFSC Code :',
                      accountModel.ifscCode ?? 'N/A',
                      context,
                    ),
                    SizedBox(height: 5.h),
                    _buildRichText('QR Code URL :', ' ', context),
                    SizedBox(height: 30.h),
                    Center(
                      child: Wrap(
                        alignment: WrapAlignment.center,
                        spacing: 15.w,
                        runSpacing: 15.h,
                        children: List.generate(accountModel.qrsList.length, (
                          index,
                        ) {
                          return GestureDetector(
                            onTap: () {
                              context.read<AccountsCubit>().deleteOneOfQrCode(
                                index,
                              );
                            },
                            child: QrImageView(
                              data: accountModel.qrsList[index].url ?? '',
                              version: QrVersions.auto,
                              size: 90.0.sp,
                              gapless: false,
                            ),
                          );
                        }),
                      ),
                    ),
                    SizedBox(height: 30.h),
                    BlocBuilder<AccountsCubit, AccountsState>(
                      bloc: context.read<AccountsCubit>()
                        ..getAllFindByVendorOrAgent(),
                      builder: (context, state) {
                        return Column(
                          children: [
                            if (accountModel.displayLiveButtonBasedOnStatus)
                              _buildCustomButton(
                                label: 'Live',
                                isLoading: (state is StopAccountLoadingState)
                                    ? true
                                    : false,
                                context: context,
                                onPressed: () {
                                  sl<AccountsCubit>().stopBankStatus(
                                    accountModel,
                                    '',
                                  );
                                },
                              ),
                            if (accountModel.displayStopButtonBasedOnStatus)
                              _buildCustomButton(
                                label: 'Stop',
                                context: context,
                                isLoading: false,
                                onPressed: () {
                                  showDialog(
                                    context: context,
                                    builder: (context) =>
                                        DisplayStopDialog(model: accountModel),
                                  );
                                },
                              ),

                            SizedBox(height: 10.h),
                          ],
                        );
                      },
                    ),
                  ],
                ),
              ),

              _editOrUpdateQr(accountModel.id, qrList: accountModel.qrsList),
            ],
          ),
        ),
      ),
    );
  }

  Widget _editOrUpdateQr(id, {required List<Qr> qrList}) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        BlocBuilder<AccountsCubit, AccountsState>(
          builder: (context, state) {
            return TextButton(
              onPressed: () {
                context.read<AccountsCubit>().scanQrCode(context);
              },
              child: Row(
                children: [
                  const Text(
                    'Upload QR ',
                    style: TextStyle(
                      decoration: TextDecoration.underline,
                      decorationColor: Colors.blue,
                      decorationThickness: 2,
                    ),
                  ),
                  Icon(Icons.upload, size: 25.sp),
                ],
              ),
            );
          },
        ),

        const SizedBox(height: 10),

        BlocBuilder<AccountsCubit, AccountsState>(
          builder: (context, state) {
            final cubit = context.watch<AccountsCubit>();
            final qrList = cubit.qrList;
            // log('Current State: $state');
            // log('QR List: $qrList');
            if (qrList!.isEmpty) return const SizedBox();
            return BlurredImageContainer(
              width: double.infinity,
              borderRadius: 25,
              isLoading: state is UpdateBankStateLoading,
              widget: Padding(
                padding: EdgeInsets.symmetric(vertical: 20.h, horizontal: 15.w),
                child: Wrap(
                  alignment: WrapAlignment.center,
                  spacing: 15.w,
                  runSpacing: 15.h,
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
                            size: 90.0.sp,
                            gapless: false,
                          ),
                          Icon(Icons.delete, color: Colors.red, size: 25.sp),
                        ],
                      ),
                    );
                  }),
                ),
              ),
              onTap: () {
                log(
                  'Before UpdateBankData Call: ${context.read<AccountsCubit>().state}',
                );
                context.read<AccountsCubit>().updateBankData(id, qrs: qrList);
                // context.read<AccountsCubit>().updateBankData(id,context:context ,qrList:qrList);
                log(
                  'After UpdateBankData Call: ${context.read<AccountsCubit>().state}',
                );
              },
            );
          },
        ),
        const SizedBox(height: 100),
      ],
    );
  }

  Widget _buildCustomButton({
    required String label,
    required bool isLoading,
    required VoidCallback onPressed,
    context,
  }) {
    return CustomButton(
      onPressed: onPressed,
      bg: AppColors.primaryColorDark,
      isValid: true,
      isBorder: true,
      isLoading: isLoading,
      text: '',
      widget: Text(label, style: const TextStyle(color: Colors.white)),
      style: Theme.of(context).textTheme.bodyMedium!.copyWith(
        fontWeight: FontWeight.w600,
        color: Colors.white,
        fontSize: 16.sp,
      ),
    );
  }

  Widget _buildAccountInfoRow(
    BuildContext context, {
    required String label,
    required String value,
    required int status,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: RichText(
            text: TextSpan(
              style: DefaultTextStyle.of(context).style,
              children: [
                TextSpan(
                  text: '$label ',
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: 12.sp,
                    decoration: TextDecoration.none,
                  ),
                ),
                TextSpan(
                  text: value,
                  style: TextStyle(
                    color: Colors.blue,
                    overflow: TextOverflow.ellipsis,
                    decoration: TextDecoration.none,
                    fontSize: 12.sp,
                  ),
                ),
              ],
            ),
          ),
        ),
        Text(
          _getStatusText(status),
          style: TextStyle(
            color: _getStatusColor(status),
            fontWeight: FontWeight.bold,
            decoration: TextDecoration.none,
          ),
        ),
      ],
    );
  }

  Widget _buildRichText(String label, String value, BuildContext context) {
    return RichText(
      text: TextSpan(
        style: DefaultTextStyle.of(context).style,
        children: [
          TextSpan(
            text: '$label ',
            style: TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.bold,
              fontSize: 12.sp,
              decoration: TextDecoration.none,
            ),
          ),
          TextSpan(
            text: value,
            style: TextStyle(
              color: Colors.blue,
              fontSize: 12.sp,
              decoration: TextDecoration.none,
            ),
          ),
        ],
      ),
    );
  }

  String _getStatusText(int status) {
    switch (status) {
      case 3:
        return 'Live';
      case 8:
        return 'Processing';
      default:
        return 'Stop';
    }
  }

  Color _getStatusColor(int status) {
    switch (status) {
      case 3:
        return Colors.green;
      case 8:
        return Colors.purple;
      default:
        return Colors.red;
    }
  }
}

class BlurredImageContainer extends StatelessWidget {
  final double width;
  final Widget widget;
  final double borderRadius;
  final void Function()? onTap;
  final bool isLoading;
  const BlurredImageContainer({
    super.key,
    required this.widget,
    this.width = 300,
    this.borderRadius = 20,
    required this.onTap,
    required this.isLoading,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: Stack(
        children: [
          Container(
            width: width,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(borderRadius),
              color: Colors.white,
            ),
            child: widget,
          ),

          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            height: 40,
            child: InkWell(
              onTap: onTap,
              child: Container(
                color: Colors.yellow,
                child: ClipRRect(
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(borderRadius),
                    bottomRight: Radius.circular(borderRadius),
                  ),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.grey.withOpacity(0.0),
                            Colors.grey.withOpacity(0.1),
                            Colors.grey.withOpacity(0.3),
                            Colors.grey.withOpacity(0.5),
                            Colors.grey.withOpacity(0.7),
                          ],
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          isLoading
                              ? const Padding(
                                  padding: EdgeInsets.all(8.0),
                                  child: CircularProgressIndicator(
                                    color: Colors.black,
                                  ),
                                )
                              : const Text(
                                  'Update ',
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                          Icon(Icons.upload, size: 30.sp),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
