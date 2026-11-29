
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:soor_app/core/themes/color_manager.dart';
import 'package:soor_app/core/themes/style_manager.dart';
import '../../view_model/register_cubit.dart';
import '../../view_model/register_state.dart';

class AcceptServiceRow extends StatelessWidget {
  const AcceptServiceRow({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<RegisterCubit, RegisterState>(
      builder: (context, state) {
        final cubit = context.read<RegisterCubit>();

        return Row(
          children: [
            Checkbox(
              value: cubit.termAccepted,
              fillColor: WidgetStateProperty.resolveWith<Color>(
                    (states) {
                  if (states.contains(WidgetState.selected)) {
                    return Colors.lightBlue;
                  }
                  return ColorManager.lightGray;
                },
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(2.r),
              ),
              checkColor: Colors.white,
              onChanged: (value) {
                cubit.changeTermAccepted(value ?? false);
              },
            ),
            Expanded(
              child: Wrap(
                children: [
                  Text(
                    "I agree to the Terms and".tr(),
                    style: StyleManager.hintText.copyWith(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  GestureDetector(
                    onTap: () {},
                    child: Text(
                      "Privacy Policy.".tr(),
                      style: StyleManager.yellowText.copyWith(
                        fontSize: 14.sp,
                        decorationColor: ColorManager.yellow,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}
