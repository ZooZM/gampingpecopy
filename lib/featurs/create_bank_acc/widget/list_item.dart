// import 'package:flutter/material.dart';
//
// class ListItem extends StatefulWidget {
//   final List<String> listItems;
//   final String headerTitle;
//
//   ListItem(this.headerTitle, this.listItems);
//
//   @override
//   State<StatefulWidget> createState() => ListItemState();
// }
//
// class ListItemState extends State<ListItem> {
//   bool isExpanded = false;
//
//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: EdgeInsets.all(isExpanded ? 8.0 : 12.0),
//       child: AnimatedContainer(
//         duration: Duration(milliseconds: 300),
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(isExpanded ? 22 : 8),
//           border: Border.all(color: Colors.pink),
//         ),
//         child: ExpansionTile(
//           key: PageStorageKey<String>(widget.headerTitle),
//           title: Text(
//             widget.headerTitle,
//             style: TextStyle(fontSize: isExpanded ? 22 : 18),
//           ),
//           trailing: AnimatedRotation(
//             turns: isExpanded ? 0.5 : 0.0, // rotates by 180 degrees when expanded
//             duration: Duration(milliseconds: 300),
//             child: Icon(
//               Icons.arrow_drop_down,
//               size: 32,
//               color: Colors.pink,
//             ),
//           ),
//           onExpansionChanged: (value) {
//             setState(() {
//               isExpanded = value;
//             });
//           },
//           children: widget.listItems.map((item) {
//             return Padding(
//               padding: const EdgeInsets.all(8.0),
//               child: InkWell(
//                 onTap: () {
//                   ScaffoldMessenger.of(context).showSnackBar(
//                     SnackBar(
//                       backgroundColor: Colors.pink,
//                       duration: Duration(milliseconds: 1000),
//                       content: Text("Selected Item $item in ${widget.headerTitle}"),
//                     ),
//                   );
//                 },
//                 child: Container(
//                   width: double.infinity,
//                   decoration: BoxDecoration(
//                     color: Colors.grey,
//                     borderRadius: BorderRadius.circular(4),
//                     border: Border.all(color: Colors.pinkAccent),
//                   ),
//                   padding: const EdgeInsets.all(8.0),
//                   child: Text(
//                     item,
//                     style: TextStyle(color: Colors.white),
//                   ),
//                 ),
//               ),
//             );
//           }).toList(),
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/create_bank_acc_cubit.dart';
import '../cubit/create_bank_acc_state.dart';
import 'custom_text_field.dart';

class CustomExpansionTiles extends StatelessWidget {
  const CustomExpansionTiles({super.key});

  @override
  Widget build(BuildContext context) {
    return   Padding(
      padding: const EdgeInsets.all(0.0),
      child: SingleChildScrollView(
        child: Column(
        
            children: [

              BlocBuilder<CreateBankAccounttCubit, AddBankAccState>(
                builder: (context, state) {
                  return  CustomExpansionTile(
                      headerTitle: "Bank Amount Ranges",
                      child:Column(
                    children: [
                      RadioListTile<int>(
                        title: const Text("Amount Range 1 (From: 1 To: 3000)"),
                        value: 1,
                        groupValue: state.selectedRange,
                        onChanged: (value) {
                          context.read<CreateBankAccounttCubit>().updateSelectedRange(value!);
                        },
                      ),
                      RadioListTile<int>(
                        title: const Text("Amount Range 2 (From: 3001 To: 10000)"),
                        value: 2,
                        groupValue: state.selectedRange,
                        onChanged: (value) {
                          context.read<CreateBankAccounttCubit>().updateSelectedRange(value!);
                        },
                      ),
                      RadioListTile<int>(
                        title: const Text("Amount Range 3 (From: 10001 To: 50000)"),
                        value: 3,
                        groupValue: state.selectedRange,
                        onChanged: (value) {
                          context.read<CreateBankAccounttCubit>().updateSelectedRange(value!);
                        },
                      ),
                      RadioListTile<int>(
                        title: const Text("All (From: 0 To: 100000000)"),
                        value: 4,
                        groupValue: state.selectedRange,
                        onChanged: (value) {
                          context.read<CreateBankAccounttCubit>().updateSelectedRange(value!);
                        },
                      ),
                    ],
                  ));
                },
              ),
        
              // BlocBuilder<CreateBankAccounttCubit, AddBankAccState>(
              //   builder: (context, state) {
              //     final paymentMethods = state.paymentMethods; // Access payment methods from the state
              //     final selectedTeams = state.teams; // Access selected teams from the state
              //
              //     return  CustomExpansionTile(
              //         headerTitle: "Payment Methods",
              //         child: Padding(
              //           padding: const EdgeInsets.all(8.0),
              //           child: Column(
              //                               children: [
              //           // Display payment method checkboxes
              //           CheckboxListTile(
              //             title: Text("IMPS"),
              //             value: paymentMethods?["IMPS"] ?? false,
              //             onChanged: (value) {
              //               context.read<CreateBankAccounttCubit>().togglePaymentMethod("IMPS");
              //             },
              //           ),
              //           CheckboxListTile(
              //             title: Text("UPI"),
              //             value: paymentMethods?["UPI"] ?? false,
              //             onChanged: (value) {
              //               context.read<CreateBankAccounttCubit>().togglePaymentMethod("UPI");
              //             },
              //           ),
              //           CheckboxListTile(
              //             title: Text("QR"),
              //             value: paymentMethods?["QR"] ?? false,
              //             onChanged: (value) {
              //               context.read<CreateBankAccounttCubit>().togglePaymentMethod("QR");
              //             },
              //           ),
              //
              //           // Display selected teams
              //           ...selectedTeams!.map((team) => Text("Selected team: $team")).toList(),
              //
              //
              //           CustomTextField(
              //             key: ValueKey("ifsc_code"),
              //             hintText: "IFSC Code",
              //             controller: TextEditingController(),
              //           ),
              //           SizedBox(height: 10,),
              //
              //           CustomTextField(
              //             key: ValueKey("upi_id"),
              //             hintText: "UPI ID *",
              //             controller: TextEditingController(),
              //           ),
              //                               ],
              //                             ),
              //         ));
              //   },
              // ),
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
                      const SizedBox(height: 10,),
                      CustomTextField(
                        key: const ValueKey("qr_code_url"),
                        hintText: "QR Code URL",
                        controller: TextEditingController(),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text("Hits: 0"),
                          Checkbox(value: false, onChanged: (value) {},),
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

class CustomExpansionTile extends StatefulWidget {
  final String headerTitle;
  final Widget child;

  const CustomExpansionTile({super.key, required this.headerTitle, required this.child});

  @override
  State<CustomExpansionTile> createState() => _CustomExpansionTileState();
}

class _CustomExpansionTileState extends State<CustomExpansionTile> {
  bool isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(bottom: 5,top: 5),
      child: AnimatedContainer(

        duration: const Duration(milliseconds: 300),
        decoration: BoxDecoration(
          // color: Colors.white,
          borderRadius: BorderRadius.circular(isExpanded ? 0 : 8),
          border: Border.all(color: Colors.grey),
        ),
         child: ExpansionTile(
          key: ValueKey(widget.headerTitle),
          title: Text(
            widget.headerTitle,
            style: TextStyle(fontSize: isExpanded ? 12 : 14, fontWeight: FontWeight.bold,),
          ),
          trailing: AnimatedRotation(
            turns: isExpanded ? 0.5 : 0.0,
            duration: const Duration(milliseconds: 300),
            child: const Icon(
              Icons.arrow_drop_down,
              size: 25,
              color: Colors.pink,
            ),
          ),
          tilePadding: const EdgeInsets.symmetric(horizontal: 10.0), // Adjust this as needed
          childrenPadding: EdgeInsets.zero, // Remove padding between tile and children
          onExpansionChanged: (value) {
            setState(() {
              isExpanded = value;
            });
          },
          children: [widget.child],
        )
        ,
      ),
    );
  }
}

