

import 'package:flutter/material.dart';

class TeamItem extends StatelessWidget {
  const TeamItem({
    super.key,
    required this.team,
    required this.isSelected,
    required this.onToggle,
  });

  final String team;
  final bool isSelected;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onToggle,
      child: Container(
        margin: const EdgeInsets.all(4.0),
        padding: const EdgeInsets.all(8.0),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16.0),
          color: isSelected ? Colors.blue : Colors.grey,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              team,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 14.0,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(width: 10.0),
            Icon(
              isSelected ? Icons.check : Icons.add,
              size: 16.0,
              color: Colors.white,
            ),
          ],
        ),
      ),
    );
  }
}