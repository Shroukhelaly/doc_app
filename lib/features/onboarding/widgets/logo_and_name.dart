import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../core/helper/spacing.dart';
import '../../../core/theming/Text_style_manager.dart';

class LogoAndName extends StatelessWidget {
  const LogoAndName({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SvgPicture.asset('assets/svgs/Frame.svg'),
        horizontalSpace(10),
        Text(
          'DocDoc',
          style: TextStylesManager.font24BlackBold,
        ),
      ],
    );
  }
}
