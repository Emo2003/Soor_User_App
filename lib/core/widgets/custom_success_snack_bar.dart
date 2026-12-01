import 'package:flutter/material.dart';
import 'package:soor_app/core/themes/color_manager.dart';
import 'package:soor_app/core/themes/style_manager.dart';

class CustomSuccessSnackBar {
  static void show(
    BuildContext context, {
    required String message,
    bool isStatus = true,
  }) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message, style: StyleManager.whiteText),
        backgroundColor: isStatus ? ColorManager.green : ColorManager.red,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
}
