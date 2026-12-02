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

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();
    context.read<HomeCubit>().getHomeSlides();
  }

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
                    current is HomeSlidesLoading ||
                    current is HomeSlidesError ||
                    current is HomeSlidesSuccess,
                builder: (context, state) {
                  debugPrint('STATE => $state');
                  if (state is HomeSlidesLoading) {
                    return SizedBox(
                      height: 170.h,
                      child: Center(
                        child: CircularProgressIndicator(
                          color: ColorManager.secondary,
                        ),
                      ),
                    );
                  } else if (state is HomeSlidesError) {
                    return SizedBox(
                      height: 170.h,
                      child: Center(child: Text(state.message)),
                    );
                  } else if (state is HomeSlidesSuccess) {
                    return PageViewHeader(slides: state.data);
                  }
                  return SizedBox(height: 170.h);
                },
              ),
              20.verticalSpace,
              ServiceRow(),
              20.verticalSpace,
              AllServices(),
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
