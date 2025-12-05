
import 'package:dartz/dartz.dart';
import 'package:e_commerece_online_c13/core/failure/faileures.dart';
import 'package:e_commerece_online_c13/domain/entity/cart/GetCartResponseEntity.dart';
import 'package:e_commerece_online_c13/domain/repository/cart/get_cart_repository.dart';
import 'package:injectable/injectable.dart';
@injectable
class DeleteInItemCartUseCase{

  GetCartRepository getCartRepository;

  DeleteInItemCartUseCase({required this.getCartRepository});

  Future<Either<Failure,GetCartResponseEntity>>invoke(String productId)async{

   return await getCartRepository.deleteItemInCart(productId);
  }

}