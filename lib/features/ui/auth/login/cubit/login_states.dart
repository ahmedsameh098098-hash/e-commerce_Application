import 'package:e_commerece_online_c13/core/failure/faileures.dart';
import 'package:e_commerece_online_c13/domain/entity/auth/RegisterresponseEntity.dart';

import '../../../../../domain/entity/auth/LoginResponseEntity.dart';

class LoginState{}

class LoginInitialState extends LoginState {}
class LoginLoadingState extends LoginState {}
class LoginSuccessState extends LoginState {
 LoginResponseEntity loginResponseEntity;
 LoginSuccessState({required this.loginResponseEntity});
}
class LoginErrorState extends LoginState {
   Failure error;
   LoginErrorState({required this.error});
}