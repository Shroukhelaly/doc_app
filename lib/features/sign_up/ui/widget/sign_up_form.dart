import 'package:doc_app/features/sign_up/ui/widget/password_validations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/helper/app_regex.dart';
import '../../../../core/helper/spacing.dart';
import '../../../../core/theming/color_manager.dart';
import '../../../../core/widgets/app_text_form_field.dart';
import '../../logic/sign_up_cubit.dart';

class SignUpForm extends StatefulWidget {
  const SignUpForm({super.key});

  @override
  State<SignUpForm> createState() => _SignUpFormState();
}

class _SignUpFormState extends State<SignUpForm> {
  bool isPasswordObscureText = true;
  bool isPasswordConfirmationObscureText = true;

  bool hasLowercase = false;
  bool hasUppercase = false;
  bool hasSpecialCharacters = false;
  bool hasNumber = false;
  bool hasMinLength = false;

  late TextEditingController passwordController;

  @override
  void initState() {
    super.initState();
    passwordController = context.read<SignUpCubit>().passwordController;
    setupPasswordControllerListener();
  }

  void setupPasswordControllerListener() {
    passwordController.addListener(() {
      setState(() {
        hasLowercase = AppRegex.hasLowerCase(passwordController.text);
        hasUppercase = AppRegex.hasUpperCase(passwordController.text);
        hasSpecialCharacters = AppRegex.hasSpecialCharacter(
          passwordController.text,
        );
        hasNumber = AppRegex.hasNumber(passwordController.text);
        hasMinLength = AppRegex.hasMinLength(passwordController.text);
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: context.read<SignUpCubit>().formKey,
      child: Column(
        children: [
          AppTextFormField(
            controller: context.read<SignUpCubit>().nameController,
            inputType: TextInputType.text,
            hintText: 'name',
            borderColor: ColorsManager.lighterGray,
            fillColor: ColorsManager.moreLightGray,
            borderRadius: 16,
            inputColor: ColorsManager.mainBlue,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Please enter a valid email';
              }
              return null;
            },
          ),
          verticalSpace(20),
          AppTextFormField(
            controller: context.read<SignUpCubit>().phoneController,
            inputType: TextInputType.phone,
            hintText: 'Your Number',
            borderColor: ColorsManager.lighterGray,
            fillColor: ColorsManager.moreLightGray,
            borderRadius: 16,
            validator: (value) {
              if (value == null ||
                  value.isEmpty ||
                  !AppRegex.isPhoneNumberValid(value)) {
                return 'Please enter a valid Number';
              }
              return null;
            },
          ),
          verticalSpace(20),
          AppTextFormField(
            controller: context.read<SignUpCubit>().emailController,
            inputType: TextInputType.emailAddress,
            hintText: 'Email',
            borderColor: ColorsManager.lighterGray,
            fillColor: ColorsManager.moreLightGray,
            borderRadius: 16,
            validator: (value) {
              if (value == null ||
                  value.isEmpty ||
                  !AppRegex.isEmailValid(value)) {
                return 'Please enter a valid email';
              }
              return null;
            },
          ),
          verticalSpace(20),
          AppTextFormField(
            controller: context.read<SignUpCubit>().passwordController,
            inputType: TextInputType.text,
            hintText: 'Password',
            borderColor: ColorsManager.lighterGray,
            fillColor: ColorsManager.moreLightGray,
            borderRadius: 16,
            obscureText: isPasswordObscureText,
            suffixIcon: GestureDetector(
              onTap: () {
                setState(() {
                  isPasswordObscureText = !isPasswordObscureText;
                });
              },
              child: Icon(
                isPasswordObscureText ? Icons.visibility_off : Icons.visibility,
              ),
            ),
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Please enter a valid password';
              }
              return null;
            },
          ),
          verticalSpace(20),
          AppTextFormField(
            controller: context.read<SignUpCubit>().confirmPasswordController,
            inputType: TextInputType.text,
            hintText: 'Confirm Password',
            borderColor: ColorsManager.lighterGray,
            fillColor: ColorsManager.moreLightGray,
            borderRadius: 16,
            obscureText: isPasswordConfirmationObscureText,
            suffixIcon: GestureDetector(
              onTap: () {
                setState(() {
                  isPasswordConfirmationObscureText =
                      !isPasswordConfirmationObscureText;
                });
              },
              child: Icon(
                isPasswordConfirmationObscureText
                    ? Icons.visibility_off
                    : Icons.visibility,
              ),
            ),
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Please enter a valid password';
              }
              return null;
            },
          ),
          verticalSpace(24),
          PasswordValidations(
            hasLowerCase: hasLowercase,
            hasUpperCase: hasUppercase,
            hasSpecialCharacters: hasSpecialCharacters,
            hasNumber: hasNumber,
            hasMinLength: hasMinLength,
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    //passwordController.dispose();
    super.dispose();
  }
}
