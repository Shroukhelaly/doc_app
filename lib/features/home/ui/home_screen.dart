import 'package:doc_app/features/home/ui/widgets/background_container.dart';
import 'package:doc_app/features/home/ui/widgets/doctors_bloc_builder.dart';
import 'package:doc_app/features/home/ui/widgets/doctors_speciality_text.dart';
import 'package:doc_app/features/home/ui/widgets/home_top_bar.dart';
import 'package:doc_app/features/home/ui/widgets/specialization_bloc_builder.dart';
import 'package:flutter/material.dart';
import '../../../core/helper/spacing.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Container(
          width: double.infinity,
          margin: const EdgeInsets.fromLTRB(20.0, 16.0, 20.0, 28.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const HomeTopBar(),
              const BackgroundContainer(),
              verticalSpace(24),
              const DoctorsSpecialityText(),
              verticalSpace(18),
              const SpecializationBlocBuilder(),
              verticalSpace(8),
              const DoctorsBlocBuilder(),
            ],
          ),
        ),
      ),
    );
  }
}
