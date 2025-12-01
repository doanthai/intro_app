import 'package:flutter/material.dart';

EdgeInsets responsivePadding(BuildContext context, {double vertical = 24}) {
  final width = MediaQuery.of(context).size.width;
  double horizontal = 16;
  if (width >= 1200) {
    horizontal = 96;
  } else if (width >= 900) {
    horizontal = 64;
  } else if (width >= 600) {
    horizontal = 32;
  }
  return EdgeInsets.symmetric(horizontal: horizontal, vertical: vertical);
}

double constrainedWidth(BuildContext context) {
  final width = MediaQuery.of(context).size.width;
  if (width >= 1200) {
    return 1100;
  } else if (width >= 900) {
    return 860;
  }
  return double.infinity;
}

