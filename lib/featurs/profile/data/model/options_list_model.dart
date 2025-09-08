







import 'package:flutter/cupertino.dart';

 class OptionsListModel   {
  final String text;
  final String ? amount;
   final Color color;
  final IconData icon;

  const OptionsListModel({
       required this.text,
      this.amount,
    required this.color,
    required this.icon,
  });

}