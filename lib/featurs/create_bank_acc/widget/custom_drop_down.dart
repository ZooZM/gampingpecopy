




import 'package:flutter/material.dart';


import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomDropdown<T> extends StatelessWidget {
  final List<T> items;
  final T? selectedItem;
  final ValueChanged<T?> onChanged;
  final String hint;
  final String Function(T) itemLabel;

  const CustomDropdown({
    super.key,
    required this.items,
    required this.selectedItem,
    required this.onChanged,
    required this.hint,
    required this.itemLabel,
  });

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<T>(
      dropdownColor: Colors.white,
      hint: Text(
        hint,
        style: TextStyle(fontSize: 12.sp, color: Colors.black),
      ),
      decoration: InputDecoration(
        enabledBorder: UnderlineInputBorder(
          borderSide: BorderSide(color: Colors.black.withOpacity(.3)),
        ),
        focusedBorder: UnderlineInputBorder(
          borderSide: BorderSide(color: Colors.black.withOpacity(.3)),
        ),
        border: UnderlineInputBorder(
          borderSide: BorderSide(color: Colors.black.withOpacity(.3)),
        ),
      ),
      initialValue: selectedItem,
      onChanged: onChanged, // Calls cubit method dynamically
      items: items.map<DropdownMenuItem<T>>((item) {
        return DropdownMenuItem<T>(
          value: item,
          child: Text(
            itemLabel(item),
            style: TextStyle(
              fontSize: 12.sp,
              color: selectedItem == item ? Colors.black : Colors.black,
            ),
          ),
        );
      }).toList(),
    );
  }
}
