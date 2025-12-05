import 'package:dartz/dartz.dart';

import '../../../../../core/failure/faileures.dart';
import '../../../../entity/auth/LoginResponseEntity.dart';
import '../../../../entity/auth/RegisterresponseEntity.dart';

abstract class AuthRemoteDataSource{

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