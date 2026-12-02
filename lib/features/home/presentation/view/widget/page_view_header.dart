import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:soor_app/features/home/domain/entities/slides_enities/slides_entity.dart';
import 'package:soor_app/features/home/presentation/view/widget/slides_items.dart';

import '../../../../../core/themes/color_manager.dart';

class PageViewHeader extends StatefulWidget {
  final List<SlidesEntity> slides;

  const PageViewHeader({super.key, required this.slides});

  @override
  State<PageViewHeader> createState() => _PageViewHeaderState();
}

class _PageViewHeaderState extends State<PageViewHeader> {
  final PageController _controller = PageController();
  int _currentIndex = 0;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final slides = widget.slides;
    if (slides.isEmpty) return const SizedBox.shrink();

    return Column(
      children: [
        SizedBox(
          height: 180.h,
          width: double.infinity,
          child: PageView.builder(
            controller: _controller,
            itemCount: slides.length,
            onPageChanged: (i) => setState(() => _currentIndex = i),
            itemBuilder: (context, index) => SlidesItems(slide: slides[index]),
          ),
        ),
        10.verticalSpace,
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(
            slides.length,
            (i) => AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              margin: EdgeInsets.symmetric(horizontal: 3.w),
              width: i == _currentIndex ? 20.w : 6.w,
              height: 6.h,
              decoration: BoxDecoration(
                color: i == _currentIndex
                    ? ColorManager.babyBlue
                    : ColorManager.lightBlue,
                borderRadius: BorderRadius.circular(10.r),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
