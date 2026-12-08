import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../themes/color_manager.dart';
import '../themes/style_manager.dart';

class CustomTextField extends StatefulWidget {
  final String hintText;
  final bool isObscured;
  final String? Function(String?)? validator;
  final TextEditingController? controller;
  final bool isEditable;
  final VoidCallback? onEditComplete;

  const CustomTextField({
    super.key,
    required this.hintText,
    this.isObscured = false,
    required this.validator,
    required this.controller,
    this.isEditable = false,
    this.onEditComplete,
  });

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  late bool isPasswordHidden;
  bool isEditing = false;

  @override
  void initState() {
    super.initState();
    isPasswordHidden = widget.isObscured;
  }

  void toggleEditing() {
    if (isEditing) {
      widget.onEditComplete?.call();
    }

    setState(() {
      isEditing = !isEditing;
    });

    if (!isEditing) {
      FocusScope.of(context).unfocus();
    }
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      readOnly: widget.isEditable && !isEditing,
      controller: widget.controller,
      validator: widget.validator,
      cursorColor: ColorManager.white,
      scrollPadding: EdgeInsets.zero,
      style: StyleManager.hintText,
      obscureText: isPasswordHidden,
      decoration: InputDecoration(
        contentPadding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.h),
        constraints: BoxConstraints(maxHeight: 50.h),
        suffixIcon: widget.isObscured
            ? IconButton(
                icon: Icon(
                  isPasswordHidden ? Icons.visibility_off : Icons.visibility,
                  color: ColorManager.gray,
                ),
                onPressed: () {
                  setState(() {
                    isPasswordHidden = !isPasswordHidden;
                  });
                },
              )
            : widget.isEditable
            ? IconButton(
                icon: Icon(
                  isEditing ? Icons.check : Icons.edit,
                  color: ColorManager.gray,
                ),
                onPressed: toggleEditing,
              )
            : null,
        hintText: widget.hintText,
        filled: true,
        hintStyle: StyleManager.hintText,
        fillColor: ColorManager.darkGray,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.r),
          borderSide: BorderSide(color: ColorManager.mediumGray, width: 1.w),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.r),
          borderSide: BorderSide(color: ColorManager.mediumGray, width: 1.w),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.r),
          borderSide: BorderSide(color: ColorManager.mediumGray, width: 1.w),
        ),
        errorStyle: TextStyle(color: Colors.redAccent, fontSize: 12.sp),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.r),
          borderSide: BorderSide(color: Colors.redAccent, width: 1.w),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.r),
          borderSide: BorderSide(color: Colors.redAccent, width: 1.w),
        ),
      ),
    );
  }
}
