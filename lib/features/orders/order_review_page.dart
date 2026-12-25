import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:soor_app/core/routes/routes_name.dart';
import 'package:soor_app/core/themes/color_manager.dart';
import 'package:soor_app/features/booking/presentation/view_model/booking_cubit.dart';
import 'package:soor_app/features/booking/presentation/view_model/booking_state.dart';
import 'package:soor_app/features/orders/widget/checkbox_row.dart';
import 'package:soor_app/features/orders/widget/payment_methods_container.dart';

import '../../core/widgets/custom_second_btn.dart';
import '../booking/presentation/view/widget/booking_details_container.dart';
import '../booking/presentation/view/widget/payment_summary_container.dart';
import '../confirm_location/widget/custom_app_bar.dart' show CustomAppBar;
import '../confirm_location/widget/location_data.dart';

class OrderReviewPage extends StatelessWidget {
  const OrderReviewPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<BookingCubit, BookingState>(
      listener: (context, state) {
        if (state is BookingSubmissionSuccess) {
          context.push(RoutesName.orderSuccess);
        } else if (state is BookingSubmissionFailure) {
          ScaffoldMessenger.of(context)
              .showSnackBar(SnackBar(content: Text(state.errorMessage)));
        }
      },
      builder: (context, state) {
        final bookingCubit = context.read<BookingCubit>();
        final isSubmitting = state is BookingSubmissionLoading;

        return Scaffold(
          appBar: PreferredSize(
            preferredSize: Size.fromHeight(kToolbarHeight),
            child: CustomAppBar(
              title: "review_details",
              onBackPressed: () {
                context.pop();
              },
            ),
          ),
          body: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Column(
              children: [
                Padding(
                  padding: EdgeInsets.all(15.sp),
                  child: Column(
                    children: [
                      const LocationData(),
                      15.verticalSpace,
                      const BookingDetailsContainer(isDetailed: true),
                      15.verticalSpace,
                      PaymentMethodsContainer(
                        initialMethod:
                            bookingCubit.bookingRequestModel.paymentMethod,
                        onMethodChanged: (value) {
                          bookingCubit.updateBookingData(paymentMethod: value);
                        },
                      ),
                      15.verticalSpace,
                      const PaymentSummaryContainer(),
                    ],
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 15.w,
                    vertical: 10.h,
                  ),
                  width: double.infinity,
                  decoration: BoxDecoration(color: ColorManager.darkGray),
                  child: Column(
                    children: [
                      const CheckboxRow(),
                      CustomSecondBtn(
                        onPressed: () {
                          if (!isSubmitting) {
                            bookingCubit.createBooking(
                              bookingRequestModel:
                                  bookingCubit.bookingRequestModel,
                            );
                          }
                        },
                        text: "pay".tr(),
                      ),
                      20.verticalSpace,
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
