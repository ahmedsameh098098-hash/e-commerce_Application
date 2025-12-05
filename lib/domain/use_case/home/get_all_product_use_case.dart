import 'package:dartz/dartz.dart';
import 'package:e_commerece_online_c13/core/failure/faileures.dart';
import 'package:e_commerece_online_c13/domain/entity/category/ProductResponseEntity.dart';
import 'package:e_commerece_online_c13/domain/repository/home_repository/home_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetAllProductUseCase{

  HomeRepository homeRepository ;

  GetAllProductUseCase({required this.homeRepository});

  Future<Either<Failure,ProductResponseEntity>>invoke()async{

    return await homeRepository.getAlProducts();
  }
}