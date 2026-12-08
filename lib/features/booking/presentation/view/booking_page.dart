import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:soor_app/core/routes/routes_name.dart';
import 'package:soor_app/core/themes/style_manager.dart';
import 'package:soor_app/features/booking/presentation/view/widget/booking_container.dart';
import 'package:soor_app/features/booking/presentation/view_model/booking_cubit.dart';
import 'package:soor_app/features/booking/presentation/view_model/booking_state.dart';

import '../../../../core/themes/color_manager.dart';

class BookingPage extends StatelessWidget {
  const BookingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Booking".tr(),
          style: StyleManager.whiteText.copyWith(
            fontWeight: FontWeight.w600,
            fontSize: 16.sp,
          ),
        ),
        backgroundColor: ColorManager.primary,
        centerTitle: true,
      ),
      body: BlocBuilder<BookingCubit, BookingState>(
        builder: (context, state) {
          if (state is BookingLoading) {
            return const Center(
              child: CircularProgressIndicator(color: ColorManager.secondary),
            );
          } else if (state is BookingFailure) {
            return Center(
              child: Text(
                state.errorMessage,
                style: StyleManager.whiteText.copyWith(color: ColorManager.red),
              ),
            );
          } else if (state is BookingSuccess) {
            final bookings = state.bookings;
            if (bookings!.isEmpty) {
              return Center(
                child: Text(
                  "No bookings found".tr(),
                  style: StyleManager.whiteText,
                ),
              );
            }
            return ListView.builder(
              itemBuilder: (context, index) {
                final booking = bookings[index];
                return BookingContainer(
                  bookingData: booking,
                  onTap: () {
                    context.push(RoutesName.bookingDetails);
                  },
                );
              },
              itemCount: bookings.length ,
            );
          }
          return const SizedBox();
        },
      ),
    );
  }
}
