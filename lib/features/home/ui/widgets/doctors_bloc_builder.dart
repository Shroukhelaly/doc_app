import 'package:doc_app/features/home/logic/home_state.dart';
import 'package:doc_app/features/home/ui/widgets/doctors_list_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../logic/home_cubit.dart';

class DoctorsBlocBuilder extends StatelessWidget {
  const DoctorsBlocBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeStates>(
      buildWhen:
          (previous, current) =>
              current is DoctorSuccess || current is DoctorError,
      builder: (context, state) {
        print('state is : $state');
        return state.maybeWhen(
          doctorSuccess: (doctorsList) {
            print('loading successfully');
            return setupSuccess(doctorsList);
          },
          doctorError: (errorHandler) {
            print('loading failed');
            return setupError();
          },
          orElse: () {
            return const SizedBox.shrink();
          },
        );
      },
    );
  }

  Widget setupSuccess(doctorsList) {
    return DoctorsListView(doctorsList: doctorsList);
  }

  Widget setupError() {
    return const SizedBox.shrink();
  }
}
