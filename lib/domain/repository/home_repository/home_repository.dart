

import 'package:dartz/dartz.dart';
import 'package:e_commerece_online_c13/core/failure/faileures.dart';
import 'package:e_commerece_online_c13/domain/entity/cart/AddTOCartResponseEntity.dart';
import 'package:e_commerece_online_c13/domain/entity/category/CategoryOrBrandResponseEntity.dart';
import 'package:e_commerece_online_c13/domain/entity/category/ProductResponseEntity.dart';

abstract class HomeRepository {

  Future<Either<Failure,CategoryOrBrandResponseEntity>>getAllCategories();
  Future<Either<Failure,CategoryOrBrandResponseEntity>>getAllBrands();
  Future<Either<Failure,ProductResponseEntity>>getAlProducts();
  Future<Either<Failure,AddToCartResponseEntity>>addProductsToCart({required String productId});
}