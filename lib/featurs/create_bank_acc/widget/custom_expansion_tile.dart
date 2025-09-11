import 'package:flutter/material.dart';

class CustomExpansionTile extends StatefulWidget {
  final String headerTitle;
  final Widget child;

  const CustomExpansionTile({
    super.key,
    required this.headerTitle,
    required this.child,
  });

  @override
  State<CustomExpansionTile> createState() => _CustomExpansionTileState();
}

class _CustomExpansionTileState extends State<CustomExpansionTile> {
  bool isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(bottom: 5, top: 5),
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
            style: TextStyle(
              fontSize: isExpanded ? 12 : 14,
              fontWeight: FontWeight.bold,
            ),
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
          tilePadding: const EdgeInsets.symmetric(
            horizontal: 10.0,
          ), // Adjust this as needed
          childrenPadding:
              EdgeInsets.zero, // Remove padding between tile and children
          onExpansionChanged: (value) {
            setState(() {
              isExpanded = value;
            });
          },
          children: [widget.child],
        ),
      ),
    );
  }
}
