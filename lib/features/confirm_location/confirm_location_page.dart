import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:soor_app/core/routes/routes_name.dart';
import 'package:soor_app/core/themes/style_manager.dart';
import 'package:soor_app/core/widgets/custom_second_btn.dart';
import 'package:soor_app/features/confirm_location/widget/custom_app_bar.dart';
import 'package:soor_app/features/confirm_location/widget/location_addition_field.dart';
import 'package:soor_app/features/confirm_location/widget/location_data.dart';
import 'package:soor_app/features/booking/presentation/view_model/booking_cubit.dart';

class ConfirmLocationPage extends StatefulWidget {
  const ConfirmLocationPage({super.key});

  @override
  State<ConfirmLocationPage> createState() => _ConfirmLocationPageState();
}

class _ConfirmLocationPageState extends State<ConfirmLocationPage> {
  late final TextEditingController areaController;
  late final TextEditingController buildingController;
  late final TextEditingController floorController;
  late final TextEditingController addressController;
  late final TextEditingController streetController;

  @override
  void initState() {
    super.initState();
    final booking = context.read<BookingCubit>().bookingRequestModel;
    areaController = TextEditingController(text: booking.areaName);
    buildingController = TextEditingController(text: booking.buildingName);
    floorController = TextEditingController(text: booking.floor);
    addressController = TextEditingController(text: booking.addressDetails);
    streetController = TextEditingController(text: booking.street);
  }

  @override
  void dispose() {
    areaController.dispose();
    buildingController.dispose();
    floorController.dispose();
    addressController.dispose();
    streetController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final booking = context.read<BookingCubit>().bookingRequestModel;
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(kToolbarHeight),
        child: CustomAppBar(
          title: "Confirm Location",
          onBackPressed: () {
            context.pop();
          },
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 15.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            LocationData(city: booking.city, region: booking.region),
            20.verticalSpace,
            Text(
              "Additional Location Details".tr(),
              style: StyleManager.title.copyWith(fontSize: 16.sp),
            ),
            20.verticalSpace,
            LocationAdditionField(
              hintText: "area_name".tr(),
              controller: areaController,
              onChanged: (value) {
                context.read<BookingCubit>().updateBookingData(areaName: value);
              },
            ),
            10.verticalSpace,
            LocationAdditionField(
              hintText: "house_number".tr(),
              controller: buildingController,
              onChanged: (value) {
                context.read<BookingCubit>().updateBookingData(
                  buildingName: value,
                );
              },
            ),
            10.verticalSpace,
            LocationAdditionField(
              hintText: "floor_number".tr(),
              controller: floorController,
              onChanged: (value) {
                context.read<BookingCubit>().updateBookingData(floor: value);
              },
            ),
            10.verticalSpace,
            LocationAdditionField(
              hintText: "additional_address_details".tr(),
              controller: addressController,
              onChanged: (value) {
                context.read<BookingCubit>().updateBookingData(
                  addressDetails: value,
                );
              },
            ),
            10.verticalSpace,
            LocationAdditionField(
              hintText: "Street",
              controller: streetController,
              onChanged: (value) {
                context.read<BookingCubit>().updateBookingData(street: value);
              },
            ),
            Spacer(),
            CustomSecondBtn(
              onPressed: () {
                context.read<BookingCubit>().updateBookingData(
                  areaName: areaController.text,
                  buildingName: buildingController.text,
                  floor: floorController.text,
                  addressDetails: addressController.text,
                  street: streetController.text,
                );
                context.push(RoutesName.orderDetails);
              },
              text: "Confirm".tr(),
            ),
          ],
        ),
      ),
    );
  }
}
