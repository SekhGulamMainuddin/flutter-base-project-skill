import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:starter_app/core/styles/app_palette.dart';
import 'package:starter_app/core/styles/app_texts.dart';
import 'package:starter_app/features/sample_feature/data/models/sample_item.dart';

class SampleCard extends StatelessWidget {
  const SampleCard({
    super.key,
    required this.item,
  });

  final SampleItem item;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: AppPalette.surface,
        border: Border.all(color: AppPalette.outline),
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          appTextS1(item.title),
          8.verticalSpace,
          appTextB2(item.description),
        ],
      ),
    );
  }
}
