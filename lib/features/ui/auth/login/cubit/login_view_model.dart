import 'package:e_commerece_online_c13/domain/use_case/auth/login_use_case.dart';
import 'package:e_commerece_online_c13/domain/use_case/auth/register_use_case.dart';
import 'package:e_commerece_online_c13/features/ui/auth/login/cubit/login_states.dart';
import 'package:e_commerece_online_c13/features/ui/auth/register/cubit/register_states.dart';
import 'package:flutter/material.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class LoginViewModel extends Cubit<LoginState> {
  LoginUseCase loginUseCase;

  LoginViewModel({required this.loginUseCase}) : super(LoginInitialState());

  TextEditingController mailController =
      TextEditingController(text: "ahmedsameh098098@gmail.com");
  TextEditingController passwordController =
      TextEditingController(text: "Ahmed0327847");

  var formKey = GlobalKey<FormState>();
  void login() async {
    emit(LoginLoadingState());
    if (formKey.currentState!.validate()) {
      print("login Successfully");

      var either = await loginUseCase.invoke(
          email: mailController.text, password: passwordController.text);
      either.fold((error) => emit(LoginErrorState(error: error)),
          (response) => emit(LoginSuccessState(loginResponseEntity: response)));
    }
  }
}
