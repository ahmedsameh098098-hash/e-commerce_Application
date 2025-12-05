import 'package:dartz/dartz.dart';
import 'package:e_commerece_online_c13/core/failure/faileures.dart';
import 'package:e_commerece_online_c13/domain/entity/auth/LoginResponseEntity.dart';
import 'package:e_commerece_online_c13/domain/entity/auth/RegisterresponseEntity.dart';

abstract class AuthRepository {

  Future<Either<Failure,RegisterResponseEntity>>register({
    required String name,
    required String email,
    required String password,
    required String rePassword,
    required String phone,
  });
  Future<Either<Failure,LoginResponseEntity>>login({
    required String email,
    required String password,

  });

}