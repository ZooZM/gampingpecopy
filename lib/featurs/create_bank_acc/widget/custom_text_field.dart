

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomTextField extends StatelessWidget {
  final String hintText;
  final TextEditingController controller;
  final TextInputType keyboardType;
  final bool obscureText;
  final void Function(String)? onChanged;
  final  FocusNode? focusNode;
  final int ?maxLines;
  String? Function(String?)?   validator;
    CustomTextField({
    super.key,
    required this.hintText,
    required this.controller,
    this.keyboardType = TextInputType.text,
    this.onChanged,
    this.maxLines,
    this.focusNode,
    this.validator,
    this.obscureText = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        // color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.grey),
        // boxShadow: [
        //   BoxShadow(
        //     color: Colors.grey.withOpacity(0.2),
        //     spreadRadius: 2,
        //     blurRadius: 5,
        //     offset: Offset(0, 3), // changes position of shadow
        //   ),
        // ],
      ),

      child: TextFormField(


        controller: controller,
        keyboardType: keyboardType,
        obscureText: obscureText,
        focusNode:focusNode,
        maxLines: maxLines,
        validator: validator,
        style: const TextStyle(color: Colors.black),
        decoration: InputDecoration(
          hintText: hintText,
          border: InputBorder.none,
          hintStyle: TextStyle(
              fontSize: 12.sp, color: Colors.black),
          enabledBorder: UnderlineInputBorder(
            borderSide: BorderSide(
                color: Colors.black.withOpacity(.3),
                width: .5),
          ),
          focusedBorder: UnderlineInputBorder(
            borderSide: BorderSide(
                color: Colors.black.withOpacity(.3),
                width: .5),
          ),
        ),
        onChanged: onChanged,

      ),
    );
  }
}

