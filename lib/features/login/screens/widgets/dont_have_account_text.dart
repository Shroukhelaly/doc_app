import 'package:doc_app/core/helper/extensions.dart';
import 'package:doc_app/core/theming/text_style_manager.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

import '../../../../core/routing/routes.dart';

class DontHaveAccountText extends StatelessWidget {
  const DontHaveAccountText({super.key});

  @override
  Widget build(BuildContext context) {
    return RichText(
      textAlign: TextAlign.center,
      text: TextSpan(
        children: [
          TextSpan(
            text: 'Don\'t have an account?',
            style: TextStylesManager.font13DarkBlueRegular,
          ),
          TextSpan(
            text: ' Sign Up',
            style: TextStylesManager.font13BlueSemiBold,
            recognizer:
                TapGestureRecognizer()
                  ..onTap = () {
                    context.pushReplacementNamed(Routes.signUpScreen);
                  },
          ),
        ],
      ),
    );
  }
}
