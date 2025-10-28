import 'package:flutter/material.dart';

class Project {
  Project({
    required this.id,
    required this.name,
    required this.description,
    required this.progress,
    required this.members,
    required this.gradientColors,
    required this.icon,
    required this.tasks,
  });

  final int id;
  final String name;
  final String description;
  final int progress; // 0..100
  final int members;
  final List<Color> gradientColors;
  final String icon; // emoji or short text
  final int tasks;
}