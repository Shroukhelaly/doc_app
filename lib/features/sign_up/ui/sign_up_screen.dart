import 'package:doc_app/features/sign_up/ui/widget/sign_up_bloc_listener.dart';
import 'package:doc_app/features/sign_up/ui/widget/sign_up_form.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/helper/spacing.dart';
import '../../../core/theming/Text_style_manager.dart';
import '../../../core/theming/color_manager.dart';
import '../../../core/widgets/app_text_button.dart';
import '../../login/screens/widgets/terms_and_conditions_text.dart';
import '../logic/sign_up_cubit.dart';
import 'widget/already_have_an_account_text.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  bool isObscureText = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.only(left: 30.w ,right: 30.w, top: 50.h  ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Create Account',
                  style: TextStylesManager.font24BlueBold.copyWith(
                    fontSize: 28,
                  ),
                ),
                verticalSpace(8),
                Text(
                  'Sign up now and start exploring all that our\napp has to offer. We are excited to welcome\nyou to our community!',
                  style: TextStylesManager.font14GrayRegular,
                ),
                verticalSpace(30),
                Column(
                  children: [
                    const SignUpForm(),
                    verticalSpace(20),
                    AppTextButton(
                      buttonText: "Create Account",
                      textStyle: TextStylesManager.font18DarkBlueSemiBold
                          .copyWith(color: ColorsManager.originalWhite),
                      onTap: () {
                        validateThenDoSignup(context);
                      },
                      borderRadius: 18,
                      width: double.infinity,
                      height: 50.h,
                    ),
                    verticalSpace(30),
                    const TermsAndConditionsText(),
                    verticalSpace(20),
                    const AlreadyHaveAnAccountText(),
                    const SignupBlocListener(),
                    verticalSpace(20)
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void validateThenDoSignup(BuildContext context) {
    if (context.read<SignUpCubit>().formKey.currentState!.validate()) {
      context.read<SignUpCubit>().emitSignUpStates();
    }
  }
}

