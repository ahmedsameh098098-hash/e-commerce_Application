
import 'package:dartz/dartz.dart';
import '../../../../../core/failure/faileures.dart';
import '../../../../entity/cart/GetCartResponseEntity.dart';


abstract class GetCartRemoteDataSource {
  Future <Either<Failure,GetCartResponseEntity>>getCart();
  Future <Either<Failure,GetCartResponseEntity>>deleteItemInCart(String productId);
  Future <Either<Failure,GetCartResponseEntity>>updateItemInCart(String productId,int count);
}