
import 'package:dartz/dartz.dart';
import 'package:e_commerece_online_c13/core/failure/faileures.dart';
import 'package:e_commerece_online_c13/domain/entity/cart/AddTOCartResponseEntity.dart';
import 'package:e_commerece_online_c13/domain/repository/home_repository/home_repository.dart';
import 'package:injectable/injectable.dart';
@injectable
class AddTOCartUseCase {

  HomeRepository homeRepository;
  AddTOCartUseCase({required this.homeRepository});

 Future<Either<Failure,AddToCartResponseEntity>> invoke( String productId)async{

    return await homeRepository.addProductsToCart(productId: productId);

  }


}