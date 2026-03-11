import 'package:flutter/material.dart';

class Quest{
  final String questId;
  final String questName;
  final String questDescription;
  List<String> goals;
  final Color color;
  final IconData icon;

  Quest({
    required this.questId,
    required this.questName,
    required this.questDescription,
    required this.goals,
    required this.color,
    required this.icon,
  });
}
