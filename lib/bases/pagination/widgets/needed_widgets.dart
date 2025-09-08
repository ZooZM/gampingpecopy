

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
 import 'package:lottie/lottie.dart';





Widget customNoDataWidget (){
  return const Center(child:
  Column(
    mainAxisAlignment: MainAxisAlignment.center,
    crossAxisAlignment: CrossAxisAlignment.center,
    children: [
      // Lottie.asset(
      //   'assets/lottie/no_data.json',
      //   width: 200.w,
      // ),
      Text("No Data Available " ,style: TextStyle(color: Colors.black),)
    ],
  )
  );
}

Widget customLoading({width}){
  return  Center(
    child:Lottie.asset(
      'assets/lottie/loading.json',
      width:width?? 130.w,
    ),
  );
}