import 'package:dartz/dartz.dart';
import 'package:e_commerece_online_c13/core/failure/faileures.dart';
import 'package:e_commerece_online_c13/domain/entity/auth/LoginResponseEntity.dart';
import 'package:e_commerece_online_c13/domain/entity/auth/RegisterresponseEntity.dart';
import 'package:e_commerece_online_c13/domain/repository/auth/AuthRepository.dart';
import 'package:e_commerece_online_c13/domain/repository/data_sources/remote_data_source/auth/auth_remote_data_source.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: AuthRepository)
class AuthRepositoryImpl implements AuthRepository {
  AuthRemoteDataSource authRemoteDataSource;

  AuthRepositoryImpl({required this.authRemoteDataSource});

  @override
  Future<Either<Failure, RegisterResponseEntity>> register(
      {required String name,
      required String email,
      required String password,
      required String rePassword,
      required String phone}) async {
    var either = await authRemoteDataSource.register(
        name: name,
        email: email,
        password: password,
        rePassword: rePassword,
        phone: phone);
    return either.fold((error) => Left(error), (response) => Right(response));
  }

  @override
  Future<Either<Failure, LoginResponseEntity>> login(
      {required String email, required String password}) async{
    var either= await authRemoteDataSource.login(
        email: email, password: password
    );
    return either.fold((error) => Left(error), (response) => Right(response));
  }
}
