import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/themes/color_manager.dart';
import '../../../../../core/themes/style_manager.dart';
import '../../../domain/entities/slides_enities/slides_entity.dart';

class SlidesItems extends StatelessWidget {
  final SlidesEntity slide;

  const SlidesItems({super.key, required this.slide});

  @override
  Widget build(BuildContext context) {
    final description = (slide.description ?? '').tr();
    final buttonText = (slide.buttonText ?? '').tr();

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 5.w),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(25.r),
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.network(
              slide.image ?? '',
              fit: BoxFit.cover,
              loadingBuilder: (context, child, progress) {
                if (progress == null) return child;
                return Container(
                  color: Colors.black12,
                  child: Center(
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: ColorManager.secondary,
                    ),
                  ),
                );
              },
              errorBuilder: (context, error, stack) => Container(
                color: Colors.black12,
                child: Icon(
                  Icons.image_not_supported_outlined,
                  size: 40.sp,
                  color: Colors.white,
                ),
              ),
            ),

            DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    ColorManager.darkGray,
                    ColorManager.background.withAlpha(30),
                  ],
                ),
              ),
            ),

            Padding(
              padding: EdgeInsets.all(16.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  if (description.isNotEmpty) 20.verticalSpace,
                  Text(
                    description,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: StyleManager.title.copyWith(
                      fontSize: 18.sp,
                      height: 1.3,
                    ),
                  ),
                  if (buttonText.isNotEmpty) ...[
                    10.verticalSpace,
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        elevation: 0,
                        minimumSize: Size(100.w, 34.h),
                        padding: EdgeInsets.symmetric(horizontal: 14.w),
                        backgroundColor: ColorManager.babyBlue,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8.r),
                        ),
                      ),
                      onPressed: () {},
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(buttonText, style: StyleManager.whiteText),
                          6.horizontalSpace,
                          Icon(
                            Icons.arrow_forward,
                            color: ColorManager.white,
                            size: 15.sp,
                          ),
                        ],
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
