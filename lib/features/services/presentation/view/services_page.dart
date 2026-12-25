import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:soor_app/core/const/assets_manager.dart';
import 'package:soor_app/core/themes/color_manager.dart';
import 'package:soor_app/core/themes/style_manager.dart';
import 'package:soor_app/core/widgets/custom_layout_app_bar.dart';
import 'package:soor_app/features/services/presentation/view/widget/service_order_container.dart';
import 'package:soor_app/features/services/presentation/view_model/services_cubit.dart';
import 'package:soor_app/features/services/presentation/view_model/services_state.dart';
import 'package:soor_app/features/booking/presentation/view_model/booking_cubit.dart';

import '../../../../core/routes/routes_name.dart';

class ServicesPage extends StatelessWidget {
  const ServicesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(50.h),
        child: CustomLayoutAppBar(title: "Services"),
      ),
      body: BlocBuilder<ServicesCubit, ServicesState>(
        builder: (context, state) {
          if (state is ServicesLoading) {
            return const Center(
              child: CircularProgressIndicator(color: ColorManager.secondary),
            );
          } else if (state is ServicesFailure) {
            return Center(
              child: Text(
                state.errorMessage,
                style: StyleManager.whiteText.copyWith(color: ColorManager.red),
              ),
            );
          } else if (state is ServicesSuccess) {
            final services = state.services;
            return ListView.separated(
              separatorBuilder: (context, index) => 10.verticalSpace,
              itemCount: services.length,
              itemBuilder: (context, index) {
                final service = services[index];
                return ServiceOrderContainer(
                  service: service,
                  iconPath: AssetsManager.singleUser,
                  isEvents: service.serviceName == "Events",
                  onPressed: () {
                    context.read<BookingCubit>().startNewBooking(
                      serviceId: service.id?.toString(),
                    );
                    context.push(RoutesName.location);
                  },
                );
              },
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }
}
