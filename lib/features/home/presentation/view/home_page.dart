import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:soor_app/core/routes/routes_name.dart';
import 'package:soor_app/features/home/presentation/view/widget/all_services.dart';
import 'package:soor_app/features/home/presentation/view/widget/booking_container.dart';
import 'package:soor_app/features/home/presentation/view/widget/custom_home_app_bar.dart';
import 'package:soor_app/features/home/presentation/view/widget/header_text.dart';
import 'package:soor_app/features/home/presentation/view/widget/page_view_header.dart';
import 'package:soor_app/features/home/presentation/view/widget/reviews_list.dart';
import 'package:soor_app/features/home/presentation/view/widget/service_row.dart';
import 'package:soor_app/features/home/presentation/view_model/home_cubit.dart';
import 'package:soor_app/features/home/presentation/view_model/home_state.dart';

import '../../../../core/themes/color_manager.dart';
import '../../../../core/themes/style_manager.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(50.h),
        child: CustomHomeAppBar(
          onTap: () {
            context.push(RoutesName.notification);
          },
        ),
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 15.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              BlocBuilder<HomeCubit, HomeState>(
                buildWhen: (previous, current) =>
                    previous.slidesStatus != current.slidesStatus ||
                    previous.slidesData != current.slidesData ||
                    previous.slidesError != current.slidesError,
                builder: (context, state) {
                  switch (state.slidesStatus) {
                    case HomeStatus.loading:
                      return Center(
                        child: CircularProgressIndicator(
                          color: ColorManager.secondary,
                        ),
                      );

                    case HomeStatus.error:
                      return Center(child: Text(state.slidesError ?? ''));

                    case HomeStatus.success:
                      return PageViewHeader(slides: state.slidesData);

                    case HomeStatus.initial:
                      return SizedBox();
                  }
                },
              ),

              20.verticalSpace,
              ServiceRow(),
              20.verticalSpace,

              BlocBuilder<HomeCubit, HomeState>(
                buildWhen: (previous, current) =>
                    previous.servicesStatus != current.servicesStatus ||
                    previous.servicesData != current.servicesData ||
                    previous.servicesError != current.servicesError,
                builder: (context, state) {
                  switch (state.servicesStatus) {
                    case HomeStatus.loading:
                      return Center(
                        child: CircularProgressIndicator(
                          color: ColorManager.secondary,
                        ),
                      );

                    case HomeStatus.error:
                      return Center(
                        child: Text(
                          state.servicesError ?? '',
                          style: StyleManager.whiteText.copyWith(
                            color: ColorManager.red,
                          ),
                        ),
                      );

                    case HomeStatus.success:
                      return AllServices(serviceEntity: state.servicesData);

                    case HomeStatus.initial:
                      return const SizedBox();
                  }
                },
              ),
              20.verticalSpace,
              HeaderText(title: "Current Booking"),
              20.verticalSpace,
              BookingContainer(),
              20.verticalSpace,
              HeaderText(title: "Customer Reviews"),
              20.verticalSpace,
              ReviewsList(),
            ],
          ),
        ),
      ),
    );
  }
}
