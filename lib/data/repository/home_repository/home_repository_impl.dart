




import 'package:dartz/dartz.dart';
import 'package:e_commerece_online_c13/core/failure/faileures.dart';
import 'package:e_commerece_online_c13/domain/entity/cart/AddTOCartResponseEntity.dart';
import 'package:e_commerece_online_c13/domain/entity/category/CategoryOrBrandResponseEntity.dart';
import 'package:e_commerece_online_c13/domain/entity/category/ProductResponseEntity.dart';
import 'package:e_commerece_online_c13/domain/repository/home_repository/home_repository.dart';
import 'package:injectable/injectable.dart';

import '../../../domain/repository/data_sources/remote_data_source/home/home_remote_data_source.dart';

@Injectable(as:HomeRepository )
class HomeRepositoryImpl implements HomeRepository {
   HomeRemoteDataSource categoryRemoteDataSource;

  HomeRepositoryImpl({required this.categoryRemoteDataSource});


  @override
  Future<Either<Failure, CategoryOrBrandResponseEntity>> getAllCategories() async{

   var either= await categoryRemoteDataSource.getAllCategories();

   return either.fold((error) => Left(error), (response) => Right(response));
  }

  @override
  Future<Either<Failure, CategoryOrBrandResponseEntity>> getAllBrands() async{
    var either= await categoryRemoteDataSource.getAllBrands();

    return either.fold((error) => Left(error), (response) => Right(response));
  }

  @override
  Future<Either<Failure, ProductResponseEntity>> getAlProducts() async{

    var either=await categoryRemoteDataSource.getAlProducts();

        return either.fold((error)=>Left(error), (response)=>Right(response));

  }

  @override
  Future<Either<Failure, AddToCartResponseEntity>> addProductsToCart({required String productId}) async{
    var either=await categoryRemoteDataSource.addProductsToCart(productId: productId);
    return either.fold((error)=>Left(error), (response)=>Right(response));
  }


}