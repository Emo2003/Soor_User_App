import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:soor_app/core/routes/routes_name.dart';
import 'package:soor_app/core/themes/style_manager.dart';
import 'package:soor_app/core/widgets/custom_second_btn.dart';
import 'package:soor_app/features/booking/presentation/view_model/booking_cubit.dart';
import 'package:soor_app/features/orders/widget/addition_details_container.dart';
import 'package:soor_app/features/orders/widget/guards_count_container.dart';
import 'package:soor_app/features/orders/widget/order_details_container.dart';

import '../../core/themes/color_manager.dart';
import '../confirm_location/widget/custom_app_bar.dart' show CustomAppBar;

class OrderDetailsPage extends StatefulWidget {
  const OrderDetailsPage({super.key});

  @override
  State<OrderDetailsPage> createState() => _OrderDetailsPageState();
}

class _OrderDetailsPageState extends State<OrderDetailsPage> {
  late int guardsCount;
  late int serviceDuration;

  @override
  void initState() {
    super.initState();
    final booking = context.read<BookingCubit>().bookingRequestModel;
    guardsCount = int.tryParse(booking.guardsCount) ?? 1;
    serviceDuration = int.tryParse(booking.durationHours) ?? 3;
  }

  void incrementGuards() {
    setState(() {
      guardsCount++;
    });
    context.read<BookingCubit>().updateBookingData(
      guardsCount: guardsCount.toString(),
    );
  }

  void decrementGuards() {
    if (guardsCount > 1) {
      setState(() {
        guardsCount--;
      });
      context.read<BookingCubit>().updateBookingData(
        guardsCount: guardsCount.toString(),
      );
    }
  }

  void incrementDuration() {
    setState(() {
      serviceDuration++;
    });
    context.read<BookingCubit>().updateBookingData(
      durationHours: serviceDuration.toString(),
    );
  }

  void decrementDuration() {
    if (serviceDuration > 3) {
      setState(() {
        serviceDuration--;
      });
      context.read<BookingCubit>().updateBookingData(
        durationHours: serviceDuration.toString(),
      );
    }
  }

  void _saveDetailsAndContinue() {
    context.read<BookingCubit>().updateBookingData(
      guardsCount: guardsCount.toString(),
      durationHours: serviceDuration.toString(),
    );
    context.push(RoutesName.orderReview);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(kToolbarHeight),
        child: CustomAppBar(
          title: "Details",
          onBackPressed: () {
            context.pop();
          },
        ),
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.all(15.sp),
            child: Column(
              children: [
                OrderDetailsContainer(
                  initialValue: context
                      .read<BookingCubit>()
                      .bookingRequestModel
                      .startDatetime,
                  onDateTimeChanged: (value) {
                    context.read<BookingCubit>().updateBookingData(
                      startDatetime: value,
                    );
                  },
                ),
                15.verticalSpace,

                GuardsCountContainer(
                  guardsCount: guardsCount,
                  serviceDuration: serviceDuration,
                  incrementGuards: incrementGuards,
                  decrementGuards: decrementGuards,
                  incrementDuration: incrementDuration,
                  decrementDuration: decrementDuration,
                ),

                15.verticalSpace,
                AdditionDetailsContainer(
                  initialDressType: context
                      .read<BookingCubit>()
                      .bookingRequestModel
                      .dressType,
                  initialLanguage: context
                      .read<BookingCubit>()
                      .bookingRequestModel
                      .language,
                  initialCoordinator: context
                      .read<BookingCubit>()
                      .bookingRequestModel
                      .hasCoordinator,
                  onDressTypeChanged: (value) {
                    context.read<BookingCubit>().updateBookingData(
                      dressType: value,
                    );
                  },
                  onLanguageChanged: (value) {
                    context.read<BookingCubit>().updateBookingData(
                      language: value,
                    );
                  },
                  onCoordinatorChanged: (value) {
                    context.read<BookingCubit>().updateBookingData(
                      hasCoordinator: value == 'yes' ? '1' : '0',
                      coordinatorName: value == 'yes' ? 'Ahmed' : '',
                      coordinatorPhone: value == 'yes' ? '+966500000001' : '',
                    );
                  },
                ),
                15.verticalSpace,
                Container(
                  width: double.infinity,
                  height: 130.h,
                  padding: EdgeInsets.all(12.sp),
                  decoration: BoxDecoration(
                    color: ColorManager.primary,
                    borderRadius: BorderRadius.circular(8.r),
                    border: Border.all(
                      color: ColorManager.darkGray,
                      width: 1.w,
                    ),
                  ),
                  child: TextFormField(
                    initialValue: context
                        .read<BookingCubit>()
                        .bookingRequestModel
                        .additionalNotes,
                    onChanged: (value) {
                      context.read<BookingCubit>().updateBookingData(
                        additionalNotes: value,
                      );
                    },
                    maxLines: 5,
                    style: StyleManager.whiteText,
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      hintText: "additional_notes_hint".tr(),
                      hintStyle: StyleManager.hintText,
                    ),
                  ),
                ),
                20.verticalSpace,
                CustomSecondBtn(
                  onPressed: () {
                    _saveDetailsAndContinue();
                  },
                  text: "request_amount",
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
