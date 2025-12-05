
import 'package:e_commerece_online_c13/core/failure/faileures.dart';
import 'package:e_commerece_online_c13/domain/entity/cart/GetCartResponseEntity.dart';

abstract class CartStates{}

class CartInitialState extends CartStates {}
class CartLoadingState extends CartStates {}
class CartSuccessState extends CartStates {
  GetCartResponseEntity getCartResponseEntity;
  CartSuccessState({required this.getCartResponseEntity});
}
class CartErrorState extends CartStates {
  Failure error;
  CartErrorState({required this.error});
}

class DeleteErrorState extends CartStates {
  Failure error;
  DeleteErrorState({required this.error});
}

class DeleteSuccessState extends CartStates {

  GetCartResponseEntity getCartResponseEntity;
  DeleteSuccessState({required this.getCartResponseEntity});
}

class DeleteLoadingState extends CartStates {}
class UpdateLoadingState extends CartStates {}
class UpdateSuccessState extends CartStates{

  GetCartResponseEntity getCartResponseEntity;
  UpdateSuccessState({required this.getCartResponseEntity});
}
class UpdateErrorState extends CartStates{

  Failure error;
  UpdateErrorState({required this.error});
}
