

import 'package:dartz/dartz.dart';
import 'package:e_commerece_online_c13/core/failure/faileures.dart';
import 'package:e_commerece_online_c13/domain/repository/cart/get_cart_repository.dart';
import 'package:e_commerece_online_c13/domain/entity/cart/GetCartResponseEntity.dart';
import 'package:injectable/injectable.dart';
@injectable
class GetCartUseCase {

  GetCartRepository getCartRepository ;

  GetCartUseCase({required this.getCartRepository});

 Future<Either<Failure,GetCartResponseEntity>> invoke()async{
    return await getCartRepository.getCart();
  }
}