import 'package:e_commerece_online_c13/domain/use_case/auth/register_use_case.dart';
import 'package:e_commerece_online_c13/features/ui/auth/register/cubit/register_states.dart';
import 'package:flutter/material.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class RegisterViewModel extends Cubit<RegisterState> {
  RegisterUSeCase registerUSeCase;

  RegisterViewModel({required this.registerUSeCase})
      : super(RegisterInitialState());
  TextEditingController fullNameController =
      TextEditingController(text: "Ahmed Sameh");
  TextEditingController phoneController =
      TextEditingController(text: "01091020692");
  TextEditingController mailController =
      TextEditingController(text: "ahmedsameh098098@gmail.com");
  TextEditingController passwordController =
      TextEditingController(text: "Ahmed0327847");
  TextEditingController rePasswordController =
      TextEditingController(text: "Ahmed0327847");
  var formKey = GlobalKey<FormState>();
  void register() async {
    if (formKey.currentState!.validate()) {
      print("register successfully");

      emit(RegisterLoadingState());
      var either = await registerUSeCase.invoke(
          name: fullNameController.text,
          email: mailController.text,
          password: passwordController.text,
          rePassword: rePasswordController.text,
          phone: phoneController.text);
      either.fold(
          (error) => emit(RegisterErrorState(error: error)),
          (response) =>
              emit(RegisterSuccessState(registerResponseEntity: response)));
    }
  }
}
