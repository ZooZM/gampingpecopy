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
  final bool? itemLoading;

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
                          visualDensity: const VisualDensity(
                            horizontal: 0,
                            vertical: -4,
                          ),
                          title: Text(
                            title,
                            style: TextStyle(fontSize: 12.sp),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),

                          subtitle: subtitle != null
                              ? Text(
                                  subtitle,
                                  style: TextStyle(
                                    fontSize: 11.sp,
                                    color: Colors.grey,
                                  ),
                                )
                              : null,

                          trailing: isSelected
                              ? Icon(
                                  Icons.check_circle,
                                  color: Colors.green,
                                  size: 15.w,
                                )
                              : widget.itemLoading == true
                              ? const SizedBox(
                                  width: 15,
                                  height: 30,
                                  child: CircularProgressIndicator(),
                                )
                              : Image.asset(
                                  Assets.iconsUpArrow,
                                  width: 15.w,
                                  height: 30.h,
                                ),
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
