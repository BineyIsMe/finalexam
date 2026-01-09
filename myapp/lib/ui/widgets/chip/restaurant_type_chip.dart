// Widget to disaply a restaurant type chip
import 'package:myapp/models/restaurant.dart';
import 'package:myapp/ui/theme.dart';
import 'package:flutter/material.dart';
import 'package:myapp/models/restaurant.dart';

class TypeChips extends StatelessWidget {
  const TypeChips({super.key, required this.restaurant});

  final Restaurant restaurant;

  @override
  Widget build(BuildContext context) {
    return Chip(
      label: Text(restaurant.name,style: TextStyle(fontSize: AppTexts.normal),),
      backgroundColor: restaurant.type.color,
    );
  }
}
