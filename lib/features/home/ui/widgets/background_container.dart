import 'package:doc_app/core/theming/Text_style_manager.dart';
import 'package:doc_app/core/theming/color_manager.dart';
import 'package:doc_app/core/widgets/app_text_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/helper/spacing.dart';

class BackgroundContainer extends StatelessWidget {
  const BackgroundContainer({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 220.h,
      child: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          Container(
            width: double.infinity,
            height: 185.h,
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24.0),
              image: const DecorationImage(
                image: AssetImage('assets/images/Background.png'),
                fit: BoxFit.cover,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Book and\nschedule with\nnearest doctor',
                  style: TextStylesManager.font18WhiteMedium.copyWith(
                    fontSize: 22,
                  ),
                  textAlign: TextAlign.start,
                ),
                verticalSpace(15),
                AppTextButton(
                  buttonText: 'Find Nearby',
                  onTap: () {},
                  width: 110.w,
                  height: 40.h,
                  borderRadius: 25,
                  backgroundColor: ColorsManager.originalWhite,
                  textStyle: TextStylesManager.font14GrayRegular.copyWith(
                    color: ColorsManager.mainBlue
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            right: 8.w,
            top: 0,
            child: Image.asset(
              'assets/images/doctor.png',
              height: 220.h,
              fit: BoxFit.cover,
            ),
          ),
        ],
      ),
    );
  }
}
