

import 'package:dartz/dartz.dart';

import '../../../../../core/failure/faileures.dart';
import '../../../../entity/cart/AddTOCartResponseEntity.dart';
import '../../../../entity/category/CategoryOrBrandResponseEntity.dart';
import '../../../../entity/category/ProductResponseEntity.dart';

abstract class HomeRemoteDataSource {
  Future<Either<Failure, CategoryOrBrandResponseEntity>> getAllCategories();
  Future<Either<Failure, CategoryOrBrandResponseEntity>> getAllBrands();
  Future<Either<Failure,ProductResponseEntity>>getAlProducts();
  Future<Either<Failure,AddToCartResponseEntity>>addProductsToCart({required String productId});
}