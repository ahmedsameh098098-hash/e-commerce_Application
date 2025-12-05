

import 'package:dartz/dartz.dart';
import 'package:e_commerece_online_c13/core/failure/faileures.dart';
import 'package:e_commerece_online_c13/domain/repository/cart/get_cart_repository.dart';
import 'package:e_commerece_online_c13/domain/repository/data_sources/remote_data_source/cart/get_cart_remote_data_source.dart';
import 'package:e_commerece_online_c13/domain/entity/cart/GetCartResponseEntity.dart';
import 'package:injectable/injectable.dart';
@Injectable(as:  GetCartRepository)
class GetCartRepositoryImpl implements GetCartRepository{

  GetCartRemoteDataSource getCartRemoteDataSource;
  GetCartRepositoryImpl({required this.getCartRemoteDataSource});
  @override
  Future<Either<Failure, GetCartResponseEntity>> getCart()async {

    var either=await getCartRemoteDataSource.getCart();

    return either.fold((error)=>Left(error), (response)=>Right(response));
  }

  @override
  Future<Either<Failure, GetCartResponseEntity>> deleteItemInCart(String productId)async {

    var either=await getCartRemoteDataSource.deleteItemInCart(productId);

    return either.fold((error)=>Left(error), (response)=>Right(response));
  }

  @override
  Future<Either<Failure, GetCartResponseEntity>> updateItemInCart(String productId, int count)async {


    var either=await getCartRemoteDataSource.updateItemInCart(productId, count);

    return either.fold((error)=>Left(error), (response)=>Right(response));
  }


}