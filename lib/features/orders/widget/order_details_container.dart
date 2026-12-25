import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:soor_app/core/themes/style_manager.dart';
import 'package:soor_app/features/orders/widget/calender_text_field.dart';
import 'package:soor_app/features/orders/widget/time_widgets/choose_time_bottom_sheet.dart';

import '../../../core/themes/color_manager.dart';
import 'custom_calender.dart';

String formatBookingStartDateTime(DateTime date, String time) {
  final match = RegExp(
    r'^(\d{1,2})(?::(\d{2}))?\s*:?\s*(AM|PM|ص|م)?$',
    caseSensitive: false,
  ).firstMatch(time.trim());

  if (match == null) {
    throw FormatException('Invalid booking time', time);
  }

  var hour = int.parse(match.group(1)!);
  final minute = int.parse(match.group(2) ?? '0');
  final period = match.group(3)?.toLowerCase();

  if (minute > 59) {
    throw FormatException('Invalid booking time', time);
  }

  if (period != null) {
    if (hour < 1 || hour > 12) {
      throw FormatException('Invalid booking time', time);
    }
    hour %= 12;
    if (period == 'pm' || period == 'م') hour += 12;
  } else if (hour > 23) {
    throw FormatException('Invalid booking time', time);
  }

  final year = date.year.toString().padLeft(4, '0');
  final month = date.month.toString().padLeft(2, '0');
  final day = date.day.toString().padLeft(2, '0');
  final formattedHour = hour.toString().padLeft(2, '0');
  final formattedMinute = minute.toString().padLeft(2, '0');

  return '$year-$month-$day $formattedHour:$formattedMinute:00';
}

class OrderDetailsContainer extends StatefulWidget {
  final String initialValue;
  final ValueChanged<String>? onDateTimeChanged;

  const OrderDetailsContainer({
    super.key,
    this.initialValue = '',
    this.onDateTimeChanged,
  });

  @override
  State<OrderDetailsContainer> createState() => _OrderDetailsContainerState();
}

class _OrderDetailsContainerState extends State<OrderDetailsContainer> {
  late final TextEditingController controller;
  DateTime? selectedDate;
  String? selectedTime;

  @override
  void initState() {
    super.initState();
    controller = TextEditingController(text: widget.initialValue);
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  Future<void> _openCalendar() async {
    final date = await showDialog<DateTime>(
      context: context,
      builder: (context) {
        return CustomCalender(
          initialDate: selectedDate ?? DateTime.now(),
          minDate: DateTime.now(),
        );
      },
    );

    if (date == null || !mounted) return;

    setState(() {
      selectedDate = date;
      selectedTime = null;
    });

    final time = await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return ChooseTimeBottomSheet(
          onSave: (selectedTime) {
            context.pop(selectedTime);
          },
        );
      },
    );

    if (!mounted) return;
    if (time == null) return;

    setState(() {
      selectedTime = time;
      controller.text =
          '${date.day.toString().padLeft(2, '0')} - '
          '${date.month.toString().padLeft(2, '0')} - '
          '${date.year}  |  $time';
    });
    widget.onDateTimeChanged?.call(formatBookingStartDateTime(date, time));
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(12.sp),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: ColorManager.darkGray, width: 1.5.w),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Booking Details".tr(), style: StyleManager.hintText),
          10.verticalSpace,

          Text(
            "Booking start date and time".tr(),
            style: StyleManager.whiteText,
          ),
          12.verticalSpace,

          CalenderTextField(controller: controller, onTap: _openCalendar),
        ],
      ),
    );
  }
}
