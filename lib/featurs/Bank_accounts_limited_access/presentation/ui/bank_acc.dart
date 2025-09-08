


// class BankAccountCubit extends Cubit<List<BankAccount>> {
//   BankAccountCubit() : super([
//     BankAccount(
//       bankName: "IOB",
//       accountName: "John Doe",
//       loginId: "Nariox708",
//       userId: "Nariox7",
//       password: "Abcd@1234",
//       amount: 10.0,
//     ),
//     BankAccount(
//       bankName: "XYZ Bank",
//       accountName: "Jane Smith",
//       loginId: "jsmith",
//       userId: "JS456",
//       password: "pass456",
//       amount: 20000.0,
//     ),
//   ]);
// }
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gamingpe/common/AppColors.dart';
import '../../widgets/bank_card.dart';
import '../controller/bank_accounts_cubit.dart';
import '../controller/bank_accounts_state.dart';

class WithdrawalScreen extends StatefulWidget {
  const WithdrawalScreen({super.key});

  @override
  _WithdrawalScreenState createState() => _WithdrawalScreenState();
}

class _WithdrawalScreenState extends State<WithdrawalScreen> {
  @override
  void initState() {
    super.initState();
     // context.read<BankAccountCubit>().loadBankAccounts();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppBar(
        title: const Text('Withdrawal'),
      ),
      body: Center(
        child: BlocBuilder<BankAccountCubit, BanksScreenState>(
          builder: (context, state) {
            if (state is GetBanksDataLoading) {
              return CircularProgressIndicator(
                color: AppColors.primaryAppColor,
              );
            } else if (state is GetBanksDataSuccess) {
              return ListView.builder(
                itemCount: state.banks.length,
                itemBuilder: (context, index) {
                  final bankAccount = state.banks[index];
                  return BankAccountCard(bankAccount: bankAccount); // Using the extracted card widget
                },
              );
            } else if (state is GetBanksDataError) {
              return Center(
                child: Text(
                  state.message,
                  style: const TextStyle(color: Colors.red), // Error message styling
                ),
              );
            } else {
              return const Center(child: Text('No bank accounts available.'));
            }
          },
        ),
      ),
    );
  }
}
