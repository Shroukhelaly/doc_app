import 'package:doc_app/core/theming/color_manager.dart';
import 'package:doc_app/core/theming/text_style_manager.dart';
import 'package:doc_app/features/login/screens/widgets/dont_have_account_text.dart';
import 'package:doc_app/features/login/screens/widgets/email_and_password.dart';
import 'package:doc_app/features/login/screens/widgets/login_bloc_listener.dart';
import 'package:doc_app/features/login/screens/widgets/terms_and_conditions_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/helper/spacing.dart';
import '../../../core/widgets/app_text_button.dart';
import '../logic/login_cubit.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      body: SafeArea(child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 30.w, vertical: 50.h),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Welcome Back',
                style: TextStylesManager.font24BlueBold.copyWith(
                  fontSize: 28
                ),
              ),
              verticalSpace(8),
              Text(
                'We\'re excited to have you back, can\'t wait to see what you\'ve been up to since you last logged in.',
                style: TextStylesManager.font14GrayRegular,
              ),
              verticalSpace(36),
              Column(
                children: [
                  const EmailAndPassword(),
                  verticalSpace(24),
                  Align(
                    alignment: AlignmentDirectional.centerEnd,
                    child: Text(
                      'Forgot Password?',
                      style: TextStylesManager.font13BlueRegular,
                    ),
                  ),
                  verticalSpace(40),
                  AppTextButton(
                    buttonText: "Login",
                    textStyle: TextStylesManager.font18DarkBlueSemiBold.copyWith(
                      color: ColorsManager.originalWhite,
                    ),
                    onTap: () {
                      validateThenDoLogin(context);
                    },
                    borderRadius: 18,
                    width: double.infinity,
                    height: 50.h,
                  ),
                  verticalSpace(16),
                  const TermsAndConditionsText(),
                  verticalSpace(60),
                  const DontHaveAccountText(),
                  const LoginBlocListener(),
                ],
              ),
            ],
          ),
        ),
      )),
    );
  }

  void validateThenDoLogin(BuildContext context) {
    if (context.read<LoginCubit>().formKey.currentState!.validate()) {
      context.read<LoginCubit>().emitLoginStates();
    }
  }
}
