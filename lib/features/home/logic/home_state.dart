import 'package:doc_app/features/home/data/models/specializations_response_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/networking/api_error_handler.dart';

part 'home_state.freezed.dart';

@freezed
class HomeStates<T> with _$HomeStates<T> {
  const factory HomeStates.initial() = _Initial;

  // Specializations States
  const factory HomeStates.specializationsLoading() = SpecializationsLoading;

  const factory HomeStates.specializationsSuccess(
    List<SpecializationsData?>? specializationDataList,
  ) = SpecializationsSuccess;

  const factory HomeStates.specializationsError({
    required ErrorHandler errorHandler,
  }) = SpecializationsError;

  // Doctors States

  const factory HomeStates.doctorSuccess(List<Doctors?>? doctorsList) =
      DoctorSuccess;

  const factory HomeStates.doctorError({required ErrorHandler errorHandler}) =
      DoctorError;
}
