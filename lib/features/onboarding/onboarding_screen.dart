import 'package:doc_app/core/helper/extensions.dart';
import 'package:doc_app/core/helper/spacing.dart';
import 'package:doc_app/core/theming/Text_style_manager.dart';
import 'package:doc_app/core/widgets/app_text_button.dart';
import 'package:doc_app/features/onboarding/widgets/doctor_image_and_text.dart';
import 'package:doc_app/features/onboarding/widgets/logo_and_name.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../core/routing/routes.dart';


class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.only(top: 30.h, bottom: 30.h),
          child: Column(
            children: [
              const LogoAndName(),
              verticalSpace(10),
              const DoctorImageAndText(),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 30.w),
                child: Column(
                  children: [
                    Text(
                      'Manage and schedule all of your medical appointments easily with Docdoc to get a new experience.',
                      style: TextStylesManager.font13GrayRegular,
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: 30.h),
                    AppTextButton(
                      buttonText: 'Get Started',
                      onTap: () {
                        context.pushNamed(Routes.loginScreen);
                      },
                      borderRadius: 25,
                      height: 52.h,
                      width: double.infinity,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
