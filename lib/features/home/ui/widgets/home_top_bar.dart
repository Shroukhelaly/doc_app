import 'package:doc_app/core/helper/extensions.dart';
import 'package:doc_app/core/helper/spacing.dart';
import 'package:doc_app/core/theming/Text_style_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../core/helper/constants.dart';
import '../../../../core/helper/shared_pref_helper.dart';
import '../../../../core/routing/routes.dart';
import '../../../../core/theming/color_manager.dart';

class HomeTopBar extends StatelessWidget {
  const HomeTopBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Hi, Omar!', style: TextStylesManager.font22BlackBold),
            Text(
              'How Are you Today?',
              style: TextStylesManager.font14GrayRegular,
            ),
          ],
        ),
        const Spacer(),
        CircleAvatar(
          radius: 26.0,
          backgroundColor: ColorsManager.moreLighterGray,
          child: SvgPicture.asset('assets/svgs/notifications.svg'),
        ),
        horizontalSpace(12),
        InkWell(
          onTap: ()async {
            await SharedPrefHelper.clearAllSecuredData();
            context.pushReplacementNamed(Routes.onBoardingScreen);
          },
          child: const Icon(Icons.logout_sharp, color: ColorsManager.originalBlack),
        ),
      ],
    );
  }
}
