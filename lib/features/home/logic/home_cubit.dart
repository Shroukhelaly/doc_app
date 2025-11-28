import 'package:doc_app/core/helper/extensions.dart';
import 'package:doc_app/core/networking/api_error_handler.dart';
import 'package:doc_app/features/home/data/repo/home_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../data/models/specializations_response_model.dart';
import 'home_state.dart';

class HomeCubit extends Cubit<HomeStates> {
  HomeCubit(this._homeRepo) : super(const HomeStates.initial());
  final HomeRepo _homeRepo;

  List<SpecializationsData?>? specializationsList = [];

  void getSpecializations() async {
    emit(const HomeStates.specializationsLoading());
    final response = await _homeRepo.getSpecialization();

    response.when(
      success: (specializationsResponseModel) {
        specializationsList =
            specializationsResponseModel.specializationDataList ?? [];

        getDoctorList(specializationId: specializationsList!.first!.id);

        emit(HomeStates.specializationsSuccess(specializationsList));
      },
      failure: (error) {
        emit(HomeStates.specializationsError(errorHandler: error));
      },
    );
  }

  void getDoctorList({required int? specializationId}) {
    List<Doctors?>? doctorsList = getDoctorsListBySpecializationId(
      specializationId,
    );
    if (!doctorsList.isNullOrEmpty()) {
      emit(HomeStates.doctorSuccess(doctorsList));
    } else {
      emit(
        HomeStates.doctorError(
          errorHandler: ErrorHandler.handle('No doctors found'),
        ),
      );
    }
  }

  getDoctorsListBySpecializationId(specializationId) {
    return specializationsList
        ?.firstWhere((specialization) => specialization?.id == specializationId)
        ?.doctorsList;
  }
}
