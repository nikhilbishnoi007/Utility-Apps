import 'package:flutter/material.dart';

class UtilityItemModel {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
    final int tabIndex;
  final WidgetBuilder builder;
  const UtilityItemModel({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.builder,
    required this.tabIndex
  });
}
