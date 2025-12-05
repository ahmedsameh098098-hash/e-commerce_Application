import 'package:e_commerece_online_c13/core/failure/faileures.dart';
import 'package:e_commerece_online_c13/domain/entity/auth/RegisterresponseEntity.dart';

class RegisterState{}

class RegisterInitialState extends RegisterState {}
class RegisterLoadingState extends RegisterState {}
class RegisterSuccessState extends RegisterState {
  RegisterResponseEntity registerResponseEntity;
  RegisterSuccessState({required this.registerResponseEntity});
}
class RegisterErrorState extends RegisterState {
   Failure error;
  RegisterErrorState({required this.error});
}