import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../manager/accounts_cubit/accounts_cubit.dart';
import 'account_card_item.dart';

class AccountList extends StatefulWidget {
  const AccountList({super.key});

  @override
  State<AccountList> createState() => _AccountListState();
}

class _AccountListState extends State<AccountList> {
  @override
  void initState() {
    super.initState();
    context.read<AccountsCubit>().getAllFindByVendorOrAgent(); // ✅ fetch once
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AccountsCubit, AccountsState>(
      builder: (context, state) {
        if (state is AccountLoadingState) {
          return const Center(child: CircularProgressIndicator());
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

          return ListView.builder(
            padding: EdgeInsets.zero,
            itemCount: data.length,
            itemBuilder: (context, index) {
              final account = data[index];
              return AccountCardItem(
                accountModel: account,
                statusLive: account.status ?? 0,
              );
            },
          );
        }

        return const Center(child: SizedBox()); // Default fallback
      },
    );
  }
}
