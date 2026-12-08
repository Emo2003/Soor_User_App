import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:soor_app/core/const/assets_manager.dart';
import 'package:soor_app/features/home/presentation/view/widget/service_container.dart';
import 'package:soor_app/features/services/domain/entities/service_entity.dart';

class AllServices extends StatelessWidget {
  final List<ServiceEntity> serviceEntity;

  const AllServices({super.key, required this.serviceEntity});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 80.h,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        separatorBuilder: (context, index) => 20.horizontalSpace,
        itemCount: serviceEntity.length,
        itemBuilder: (context, index) {
          final service = serviceEntity[index];

          return ServiceContainer(
            service: service,
            iconPath: service.iconUrl ?? AssetsManager.singleUser,
            isEvents: service.serviceName == "Events",
          );
        },
      ),
    );
  }
}
