import 'package:doc_app/core/theming/text_style_manager.dart';
import 'package:flutter/material.dart';

class DoctorsSpecialityText extends StatelessWidget {
  const DoctorsSpecialityText({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          'Doctors Speciality',
          style: TextStylesManager.font18DarkBlueSemiBold.copyWith(
            fontSize: 20
          ),
        ),
        const Spacer(),
        Text(
          'See All',
          style: TextStylesManager.font12BlueRegular,
        ),
      ],
    );
  }
}