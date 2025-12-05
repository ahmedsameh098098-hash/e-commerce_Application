

import 'package:dartz/dartz.dart';
import 'package:e_commerece_online_c13/core/failure/faileures.dart';
import 'package:e_commerece_online_c13/domain/entity/cart/GetCartResponseEntity.dart';

abstract class GetCartRepository {

  Future <Either<Failure,GetCartResponseEntity>>getCart();
  Future <Either<Failure,GetCartResponseEntity>>deleteItemInCart(String productId);
  Future <Either<Failure,GetCartResponseEntity>>updateItemInCart(String productId,int count);

}