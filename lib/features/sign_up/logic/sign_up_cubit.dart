import 'package:bloc/bloc.dart';
import 'package:doc_app/features/sign_up/data/models/sign_up_request_body.dart';
import 'package:doc_app/features/sign_up/data/repo/sign_up_repo.dart';
import 'package:doc_app/features/sign_up/logic/sign_up_state.dart';
import 'package:flutter/material.dart';

import '../../../core/networking/api_error_handler.dart';


class SignUpCubit extends Cubit<SignupState> {
  SignUpCubit(this._signUpRepo) : super(const SignupState.initial());
  final SignUpRepo _signUpRepo;


  TextEditingController nameController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();

  final formKey = GlobalKey<FormState>();

  void emitSignUpStates() async {
    emit(const SignupState.signupLoading());
    final response = await _signUpRepo.signUp(
      SignupRequestBody(
        name: nameController.text,
        email: emailController.text,
        phone: phoneController.text,
        password: passwordController.text,
        passwordConfirmation: confirmPasswordController.text,
        gender: 0,
      ),
    );

    response.when(success: (signupResponse) {
      emit(SignupState.signupSuccess(signupResponse));
    }, failure: (ErrorHandler errorHandler) {
      emit(SignupState.signupError(
          error: errorHandler.apiErrorModel.message ?? ''));
    });
  }}

