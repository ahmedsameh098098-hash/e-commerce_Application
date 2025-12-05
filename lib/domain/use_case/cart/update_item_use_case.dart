

import 'package:dartz/dartz.dart';
import 'package:e_commerece_online_c13/core/failure/faileures.dart';
import 'package:e_commerece_online_c13/domain/repository/cart/get_cart_repository.dart';
import 'package:e_commerece_online_c13/domain/entity/cart/GetCartResponseEntity.dart';
import 'package:injectable/injectable.dart';
@injectable
class UpdateCartUseCase {

  GetCartRepository getCartRepository ;

  UpdateCartUseCase({required this.getCartRepository});

  Future<Either<Failure,GetCartResponseEntity>> invoke(String productId,int count)async{
    return await getCartRepository.updateItemInCart(productId, count);
  }
}