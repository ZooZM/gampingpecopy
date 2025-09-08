import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gamingpe/featurs/create_bank_acc/cubit/add_bank_acc_cubit.dart';

import '../../accounts/presentation/manager/accounts_cubit/accounts_cubit.dart';
import '../cubit/drop_down/drop_down_cubit.dart';
import '../widget/custom_drop_down.dart';
import '../widget/custom_text_field.dart';
import '../widget/list_item.dart';
import '../widget/team_widget.dart';

class CreatAccountScreen extends StatelessWidget {
  final List<String> sampleData = ["Item1", "Item2", "Item3", "Item4"];

  CreatAccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Create Bank Account')),
      body: MultiBlocProvider(
        providers: [
          BlocProvider<DropdownCubit<String>>(
            create: (_) => DropdownCubit<String>(),
          ),
          BlocProvider<AddBankAccCubit>(
            create: (_) => AddBankAccCubit(AccountsInitial()),
          ),
        ],
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Center(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  const SizedBox(height: 20),

                  BlocBuilder<DropdownCubit<String>, String?>(
                    builder: (context, selectedItem) {
                      return CustomDropdown<String>(
                        hint: "Bank Name *",
                        items: sampleData,
                        selectedItem: selectedItem,
                        onChanged: (value) => context
                            .read<DropdownCubit<String>>()
                            .selectItem(value),
                        itemLabel: (item) => item,
                      );
                    },
                  ),
                  // BlocBuilder<DropdownCubit<String>, String?>(
                  //   builder: (context, selectedItem) {
                  //     return Text(
                  //       selectedItem == null
                  //           ? "No item selected"
                  //           : "Selected: $selectedItem",
                  //       style: TextStyle(fontSize: 16),
                  //     );
                  //   },
                  // ),
                  const SizedBox(height: 20),
                  CustomTextField(
                    hintText: "Merchant Id *",
                    controller: TextEditingController(),
                  ),
                  const SizedBox(height: 20),

                  BlocBuilder<DropdownCubit<String>, String?>(
                    builder: (context, selectedItem) {
                      return CustomDropdown<String>(
                        hint: "Bank Account Name *",
                        items: sampleData,
                        selectedItem: selectedItem,
                        onChanged: (value) => context
                            .read<DropdownCubit<String>>()
                            .selectItem(value),
                        itemLabel: (item) => item,
                      );
                    },
                  ),
                  const SizedBox(height: 20),
                  CustomTextField(
                    hintText: "Bank Account Number *",
                    controller: TextEditingController(),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      Expanded(
                        child: BlocBuilder<DropdownCubit<String>, String?>(
                          builder: (context, selectedItem) {
                            return CustomDropdown<String>(
                              hint: "Account Nature",
                              items: sampleData,
                              selectedItem: selectedItem,
                              onChanged: (value) => context
                                  .read<DropdownCubit<String>>()
                                  .selectItem(value),
                              itemLabel: (item) => item,
                            );
                          },
                        ),
                      ),
                      const SizedBox(width: 5),
                      Expanded(
                        child: CustomTextField(
                          hintText: "Customer ID",
                          controller: TextEditingController(),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      Expanded(
                        child: CustomTextField(
                          hintText: "Daily Limit",
                          controller: TextEditingController(),
                        ),
                      ),
                      const SizedBox(width: 5),
                      Expanded(
                        child: CustomTextField(
                          hintText: "Limit Percentage",
                          controller: TextEditingController(),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      Expanded(
                        child: BlocBuilder<DropdownCubit<String>, String?>(
                          builder: (context, selectedItem) {
                            return CustomDropdown<String>(
                              hint: "Remarks *",
                              items: sampleData,
                              selectedItem: selectedItem,
                              onChanged: (value) => context
                                  .read<DropdownCubit<String>>()
                                  .selectItem(value),
                              itemLabel: (item) => item,
                            );
                          },
                        ),
                      ),
                      const SizedBox(width: 5),
                      Expanded(
                        child: CustomTextField(
                          hintText: "Bank URL",
                          controller: TextEditingController(),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),
                  const RelatedToWidget(),
                  const SizedBox(height: 20),
                  CustomTextField(
                    hintText: "Login ID",
                    controller: TextEditingController(),
                  ),
                  const SizedBox(height: 20),
                  CustomTextField(
                    hintText: "User ID",
                    controller: TextEditingController(),
                  ),
                  const SizedBox(height: 20),
                  CustomTextField(
                    hintText: "Password",
                    controller: TextEditingController(),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      Expanded(
                        child: CustomTextField(
                          hintText: "Transaction password",
                          controller: TextEditingController(),
                        ),
                      ),
                      const SizedBox(width: 5),
                      Expanded(
                        child: CustomTextField(
                          hintText: "OTP Access",
                          controller: TextEditingController(),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),

                  const CustomExpansionTiles(),
                  ElevatedButton(
                    onPressed: () {
                      // Your onPressed functionality here
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      // Background color (navy blue)
                      minimumSize: const Size(200, 50),
                      // Width of 200 and height of 50
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(
                          12,
                        ), // Set the radius for rounded corners
                      ),
                    ),
                    child: const Text(
                      'Create an account', // Your button text
                      style: TextStyle(
                        color: Colors.white, // Text color (white)
                        fontSize: 16, // Font size 16
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
