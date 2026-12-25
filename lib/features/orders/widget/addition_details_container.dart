import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:soor_app/features/orders/widget/selected_card.dart';

import '../../../core/themes/color_manager.dart';
import '../../../core/themes/style_manager.dart';

class AdditionDetailsContainer extends StatefulWidget {
  final String initialDressType;
  final String initialLanguage;
  final String initialCoordinator;
  final ValueChanged<String>? onDressTypeChanged;
  final ValueChanged<String>? onLanguageChanged;
  final ValueChanged<String>? onCoordinatorChanged;

  const AdditionDetailsContainer({
    super.key,
    this.initialDressType = '',
    this.initialLanguage = '',
    this.initialCoordinator = '',
    this.onDressTypeChanged,
    this.onLanguageChanged,
    this.onCoordinatorChanged,
  });

  @override
  State<AdditionDetailsContainer> createState() =>
      _AdditionDetailsContainerState();
}

class _AdditionDetailsContainerState extends State<AdditionDetailsContainer> {
  String? selectedDressCode;
  String? selectedLanguageCode;
  String? selectedCoordinate;

  @override
  void initState() {
    super.initState();
    selectedDressCode = switch (widget.initialDressType.toLowerCase()) {
      'formal' => 'formal',
      'full suit' || 'full_suit' => 'full_suit',
      'casual' => 'casual',
      _ => null,
    };
    selectedLanguageCode = switch (widget.initialLanguage.toLowerCase()) {
      'ar' || 'arabic' => 'arabic',
      'en' || 'english' => 'english',
      _ => null,
    };
    selectedCoordinate = switch (widget.initialCoordinator) {
      '1' || 'yes' => 'yes',
      '0' || 'no' => 'no',
      _ => null,
    };
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(12.sp),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: ColorManager.darkGray, width: 1.5.w),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("additional_details".tr(), style: StyleManager.hintText),
          7.verticalSpace,
          Text("dress_code".tr(), style: StyleManager.whiteText),
          7.verticalSpace,
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            spacing: 5.w,
            children: [
              Expanded(
                child: SelectedCard(
                  title: "formal",
                  isSelected: selectedDressCode == 'formal',
                  onTap: () {
                    setState(() {
                      selectedDressCode = 'formal';
                    });
                    widget.onDressTypeChanged?.call('Formal');
                  },
                ),
              ),
              Expanded(
                child: SelectedCard(
                  title: "full_suit",
                  isSelected: selectedDressCode == 'full_suit',
                  onTap: () {
                    setState(() {
                      selectedDressCode = 'full_suit';
                    });
                    widget.onDressTypeChanged?.call('Full Suit');
                  },
                ),
              ),
              Expanded(
                child: SelectedCard(
                  title: "casual",
                  isSelected: selectedDressCode == 'casual',
                  onTap: () {
                    setState(() {
                      selectedDressCode = 'casual';
                    });
                    widget.onDressTypeChanged?.call('Casual');
                  },
                ),
              ),
            ],
          ),
          10.verticalSpace,
          Text("required_language".tr(), style: StyleManager.whiteText),
          7.verticalSpace,
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            spacing: 5.w,
            children: [
              Expanded(
                child: SelectedCard(
                  title: "arabic",
                  isSelected: selectedLanguageCode == 'arabic',
                  onTap: () {
                    setState(() {
                      selectedLanguageCode = 'arabic';
                    });
                    widget.onLanguageChanged?.call('ar');
                  },
                ),
              ),
              Expanded(
                child: SelectedCard(
                  title: "english",
                  isSelected: selectedLanguageCode == 'english',
                  onTap: () {
                    setState(() {
                      selectedLanguageCode = 'english';
                    });
                    widget.onLanguageChanged?.call('en');
                  },
                ),
              ),
            ],
          ),
          10.verticalSpace,
          Text("coordinator_available".tr(), style: StyleManager.whiteText),
          7.verticalSpace,
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            spacing: 5.w,
            children: [
              Expanded(
                child: SelectedCard(
                  title: "yes",
                  isSelected: selectedCoordinate == 'yes',
                  onTap: () {
                    setState(() {
                      selectedCoordinate = 'yes';
                    });
                    widget.onCoordinatorChanged?.call('yes');
                  },
                ),
              ),
              Expanded(
                child: SelectedCard(
                  title: "no",
                  isSelected: selectedCoordinate == 'no',
                  onTap: () {
                    setState(() {
                      selectedCoordinate = 'no';
                    });
                    widget.onCoordinatorChanged?.call('no');
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
