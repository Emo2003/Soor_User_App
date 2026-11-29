import 'package:flutter/material.dart';
import 'package:soor_app/core/themes/color_manager.dart';
import 'package:soor_app/core/themes/style_manager.dart';

class CustomSnackBarError {
  static void show(BuildContext context, {required String message}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message, style: StyleManager.whiteText),
        backgroundColor: ColorManager.red,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
}
