




import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../common/AppColors.dart';
import '../../../../../core/util/app_consts.dart';
import '../../../../../generated/assets.dart';
import '../../../../complaint/data/model/complaint_bank_acc_model.dart';
class SearchListWidget<T> extends StatefulWidget {
  final List<T> listOfSearchedPlaces;
  final void Function(T selected)? onTap;
  final TextEditingController inputTextField;
  final bool loading;
  final bool ? itemLoading;

  const SearchListWidget({
    Key? key,
    required this.listOfSearchedPlaces,
    required this.onTap,
    required this.loading,
      this.itemLoading,
    required this.inputTextField,
  }) : super(key: key);

  @override
  State<SearchListWidget<T>> createState() => _SearchListWidgetState<T>();
}

class _SearchListWidgetState<T> extends State<SearchListWidget<T>> {
  int? selectedIndex;

  @override
  Widget build(BuildContext context) {
    if (widget.listOfSearchedPlaces.isEmpty && !widget.loading) {
      return const SizedBox();
    }

    return Container(
      height: widget.loading ? 50.h : null,
      width: widget.loading ? 200.w : 400.w,
      decoration: K.whiteBoxDecoration(contextt: context),
      padding: EdgeInsets.only(top: 10.h),
      child: SizedBox(
        height: 200,
        child: widget.loading && widget.inputTextField.text.isNotEmpty
            ? const Center(child: Text('loading...'))
            : ListView.builder(
          itemCount: widget.listOfSearchedPlaces.length,
          itemBuilder: (context, index) {
            final item = widget.listOfSearchedPlaces[index];
            String title = '';
            String? subtitle;

            if (item is ComplaintBankAccount) {
              title = item.name ?? '';
            } else if (item is Map<String, dynamic>) {
              title = item['name'] ?? '';
              subtitle = '${item['count']} messages';
            }

            final isSelected = selectedIndex == index;

            return Column(
              children: [
                GestureDetector(
                  onTap: () async {
                    setState(() => selectedIndex = index);
                    widget.onTap?.call(item);
                  },
                  child: ListTile(
                    visualDensity:   const VisualDensity(horizontal: 0, vertical: -4),
                    title: Text(
                      title,
                      style: TextStyle(fontSize: 12.sp),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),

                    subtitle: subtitle != null
                        ? Text(subtitle, style: TextStyle(fontSize: 11.sp, color: Colors.grey))
                        : null,

                    trailing: isSelected
                        ? Icon(Icons.check_circle, color: Colors.green, size: 15.w)
                        : widget.itemLoading ==true
                        ?  const SizedBox(
                          width: 15,
                          height: 30,
                          child: CircularProgressIndicator(),
                        ):
                    Image.asset(Assets.iconsUpArrow, width: 15.w, height: 30.h),
                  ),
                ),
                if (index < widget.listOfSearchedPlaces.length - 1)
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 10.w),
                    child: Divider(
                      color: AppColors.grey.withOpacity(.5),
                      thickness: 1,
                    ),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }
}

// class SearchListWidget<T> extends StatelessWidget {
//   List<T> listOfSearchedPlaces;
//   void Function(T selected)? onTap;
//   TextEditingController inputTextField;
//
//   final bool loading;
//   final bool ?success;
//   final bool ?itemLoading;
//   SearchListWidget(
//       {super.key,
//         required this.listOfSearchedPlaces,
//         required this.onTap,
//         required this.loading,
//           this.itemLoading,
//           this.success,
//         required this.inputTextField
//       });
//   @override
//   Widget build(BuildContext context) {
//     return ((listOfSearchedPlaces.isEmpty&& !loading)  )?
//      const SizedBox(
//       child: Text('',style: TextStyle(color: Colors.black),),
//     ):
//
//     Container(
//       height:loading?50.h:null,
//       width:loading?200.w: 400.w,
//       decoration:K.whiteBoxDecoration(contextt: context),
//       padding: EdgeInsets.only(top: 10.h),
//       child:SizedBox(
//         height: 200,
//         child:loading &&
//           inputTextField.text.isNotEmpty?
//       const Center(
//         child: Text('loading...'   ),
//       ):
//
//       ListView.builder(
//         scrollDirection: Axis.vertical,
//         shrinkWrap: true,
//
//         padding: EdgeInsets.zero,
//         itemCount:listOfSearchedPlaces.length,
//         // itemBuilder: (context, index) {
//         //   var item = listOfSearchedPlaces[index];
//         //   var title;
//         //      if(item is ComplaintBankAccount){
//         //       title = item.name.toString() ??'';
//         //      }
//         //   return  Column(
//         //     mainAxisAlignment: MainAxisAlignment.center,
//         //     crossAxisAlignment: CrossAxisAlignment.center,
//         //     children: [
//         //       GestureDetector(
//         //         onTap: () {
//         //           // print(item.structuredFormatting?.secondaryText);
//         //         },
//         //         child: Container(
//         //           decoration: BoxDecoration(
//         //             borderRadius: BorderRadius.circular(10),
//         //           ),
//         //           child: ListTile(
//         //               visualDensity:
//         //               const VisualDensity(horizontal: 0, vertical: -4),
//         //
//         //               title: Text(
//         //               title,
//         //                 style: TextStyle(fontSize: 12.sp),
//         //                 maxLines: 1,
//         //               ),
//         //               trailing:Image.asset( Assets.iconsUpArrow,width: 15.w,height: 30.h,),
//         //               onTap: () async {
//         //                  onTap?.call(item);
//         //               }),
//         //         ),
//         //       ),
//         //       index == listOfSearchedPlaces.length - 1
//         //           ? const SizedBox( )
//         //           :
//         //       Padding(
//         //         padding:EdgeInsets.only(left: 10.0.w,right: 10.w),
//         //         child: Divider(
//         //           color: AppColors.grey.withOpacity(.5),
//         //           thickness: 1,
//         //         ),
//         //       ),
//         //     ],
//         //   );
//         // },
//           itemBuilder: (context, index) {
//             var item = listOfSearchedPlaces[index];
//             print( ' "$item ,listOfSearchedPlaces ${listOfSearchedPlaces.length}');
//
//             String title = '';
//             String? subtitle;
//
//             // 💡 Detect type and extract display info
//             if (item is ComplaintBankAccount) {
//               title = item.name ?? '';
//             } else if (item is Map<String, dynamic>) {
//               // SMS sender display
//               title = item['name'] ?? '';
//               subtitle = '${item['count']} messages';
//             }
//
//             return Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               crossAxisAlignment: CrossAxisAlignment.center,
//               children: [
//                 GestureDetector(
//                   child: Container(
//                     decoration: BoxDecoration(
//                       borderRadius: BorderRadius.circular(10),
//                     ),
//                     child: ListTile(
//                       visualDensity: const VisualDensity(horizontal: 0, vertical: -4),
//                       title: Text(
//                         title,
//                         style: TextStyle(fontSize: 12.sp),
//                         maxLines: 1,
//                         overflow: TextOverflow.ellipsis,
//                       ),
//                       subtitle: subtitle != null
//                           ? Text(
//                         subtitle,
//                         style: TextStyle(fontSize: 11.sp, color: Colors.grey),
//                       )
//                           : null,
//                       trailing:
//             itemLoading==true?
//                       const SizedBox(
//                         width: 15,
//                         height: 30,
//                         child: CircularProgressIndicator(),
//                       ): success==true?
//                       Icon(
//                         Icons.check_circle,
//                         color: Colors.green,
//                         size: 15.w,
//                       ):
//             Image.asset(
//                         Assets.iconsUpArrow,
//                         width: 15.w,
//                         height: 30.h,
//                       ),
//                       onTap: () async {
//                         onTap?.call(item);
//                       },
//                     ),
//                   ),
//                 ),
//                 if (index < listOfSearchedPlaces.length - 1)
//                   Padding(
//                     padding: EdgeInsets.symmetric(horizontal: 10.w),
//                     child: Divider(
//                       color: AppColors.grey.withOpacity(.5),
//                       thickness: 1,
//                     ),
//                   ),
//               ],
//             );
//           }
//
//       ),
//
//       ),
//     );
//   }
// }
