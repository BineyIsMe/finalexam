// Widget to disaply a restaurant stars chip

import 'package:myapp/ui/theme.dart';
import 'package:flutter/material.dart';

class StartChips extends StatelessWidget {
  const StartChips({super.key, required this.star});

  final double star;

  @override
  Widget build(BuildContext context) {
    return Chip(
      avatar: Icon(Icons.star, size: 22),
      label: Text(
        star.toStringAsFixed(1),
        style: TextStyle(fontSize: AppTexts.normal),
      ),
    );
  }
}
