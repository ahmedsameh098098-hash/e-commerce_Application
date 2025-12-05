import 'package:dartz/dartz.dart';
import 'package:e_commerece_online_c13/core/failure/faileures.dart';
import 'package:e_commerece_online_c13/domain/entity/auth/LoginResponseEntity.dart';
import 'package:e_commerece_online_c13/domain/repository/auth/AuthRepository.dart';
import 'package:injectable/injectable.dart';

@injectable
class LoginUseCase{

  AuthRepository authRepository;
  LoginUseCase({required this.authRepository});

  Future<Either<Failure,LoginResponseEntity>>invoke(
      {required String email, required String password})async{

    return await authRepository.login(email: email, password: password);
  }

}