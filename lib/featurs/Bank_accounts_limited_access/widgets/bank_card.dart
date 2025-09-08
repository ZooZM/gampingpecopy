import 'package:flutter/material.dart';

import '../../../common/AppColors.dart';
import '../data/models/bank_account.dart';

class BankAccountCard extends StatelessWidget {
  final BankAccount bankAccount;

  const BankAccountCard({super.key, required this.bankAccount});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        // Handle onTap or navigation logic

        // Navigator.push(
        //              context,
        //              MaterialPageRoute(
        //                builder: (context) => TransferScreen(
        //                  bankAccounts: bankAccount.beneficiaryAccounts??[],
        //                  selectedBankAccount: bankAccount, progressValue: null,
        //                ),
        //              ),
        //            );
        ///....

        // Navigator.push(
        //               context,
        //               MaterialPageRoute(
        //                 builder: (context) =>
        //                     // BankWebView(
        //                     CaptchaInteraction22(
        //                   bankAccount: bankAccount
        //                     )
        //                   // NewWebView(bankAccount: bankAccount )
        //
        //               ),
        //             );
      },
      child: Card(
        color: AppColors.bg,
        margin: const EdgeInsets.all(8.0),
        elevation: 5,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Text(
                  bankAccount.name,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: AppColors.blackColor,
                  ),
                ),
              ),
              const SizedBox(height: 8),
              _buildAccountInfo('A/c Name: ', bankAccount.name),
              _buildAccountInfo('User Name: ', bankAccount.loginId),
              _buildAccountInfo('User ID: ', bankAccount.username),
              _buildAccountInfo('Password: ', bankAccount.password),
              _buildAccountInfo('Amount: ', bankAccount.dailyIncome.toString()),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAccountInfo(String label, String? value) {
    return Text(
      '$label${value ?? ''}',
      style: TextStyle(color: AppColors.blackColor),
    );
  }
}
