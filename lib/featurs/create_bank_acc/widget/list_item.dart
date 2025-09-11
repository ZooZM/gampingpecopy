import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gamingpe/featurs/create_bank_acc/widget/custom_expansion_tile.dart';

import '../cubit/create_bank_acc_cubit.dart';
import '../cubit/create_bank_acc_state.dart';
import 'custom_text_field.dart';

class CustomExpansionTiles extends StatelessWidget {
  const CustomExpansionTiles({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(0.0),
      child: SingleChildScrollView(
        child: Column(
          children: [
            BlocBuilder<CreateBankAccounttCubit, AddBankAccState>(
              builder: (context, state) {
                return CustomExpansionTile(
                  headerTitle: "Bank Amount Ranges",
                  child: Column(
                    children: [
                      RadioListTile<int>(
                        title: const Text("Amount Range 1 (From: 1 To: 3000)"),
                        value: 1,
                        groupValue: state.selectedRange,
                        onChanged: (value) {
                          context
                              .read<CreateBankAccounttCubit>()
                              .updateSelectedRange(value!);
                        },
                      ),
                      RadioListTile<int>(
                        title: const Text(
                          "Amount Range 2 (From: 3001 To: 10000)",
                        ),
                        value: 2,
                        groupValue: state.selectedRange,
                        onChanged: (value) {
                          context
                              .read<CreateBankAccounttCubit>()
                              .updateSelectedRange(value!);
                        },
                      ),
                      RadioListTile<int>(
                        title: const Text(
                          "Amount Range 3 (From: 10001 To: 50000)",
                        ),
                        value: 3,
                        groupValue: state.selectedRange,
                        onChanged: (value) {
                          context
                              .read<CreateBankAccounttCubit>()
                              .updateSelectedRange(value!);
                        },
                      ),
                      RadioListTile<int>(
                        title: const Text("All (From: 0 To: 100000000)"),
                        value: 4,
                        groupValue: state.selectedRange,
                        onChanged: (value) {
                          context
                              .read<CreateBankAccounttCubit>()
                              .updateSelectedRange(value!);
                        },
                      ),
                    ],
                  ),
                );
              },
            ),

            CustomExpansionTile(
              headerTitle: "QR Codes",
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  children: [
                    CustomTextField(
                      key: const ValueKey("qr_name"),
                      hintText: "QR Name (QR-1, QR-2, etc.)",
                      controller: TextEditingController(),
                    ),
                    const SizedBox(height: 10),
                    CustomTextField(
                      key: const ValueKey("qr_code_url"),
                      hintText: "QR Code URL",
                      controller: TextEditingController(),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text("Hits: 0"),
                        Checkbox(value: false, onChanged: (value) {}),
                        const Text("Is Active?"),
                      ],
                    ),
                    TextButton(
                      onPressed: () {},
                      child: const Text("+ Add More QR Code"),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
