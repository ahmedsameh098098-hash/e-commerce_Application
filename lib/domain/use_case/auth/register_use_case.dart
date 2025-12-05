import 'package:dartz/dartz.dart';
import 'package:e_commerece_online_c13/core/failure/faileures.dart';
import 'package:e_commerece_online_c13/domain/entity/auth/RegisterresponseEntity.dart';
import 'package:e_commerece_online_c13/domain/repository/auth/AuthRepository.dart';
import 'package:injectable/injectable.dart';

@injectable
class RegisterUSeCase {
  AuthRepository authRepository;

  RegisterUSeCase({required this.authRepository});
  Future<Either<Failure,RegisterResponseEntity>>invoke({
    required String name,
    required String email,
    required String password,
    required String rePassword,
    required String phone,
  })async{

  return await authRepository.register(name: name, email: email, password: password,
       rePassword: rePassword, phone: phone);
  }
}