

import 'package:e_commerece_online_c13/core/failure/faileures.dart';
import 'package:e_commerece_online_c13/domain/entity/cart/AddTOCartResponseEntity.dart';
import 'package:e_commerece_online_c13/domain/entity/category/ProductResponseEntity.dart';

class ProductStates{}

class ProductInitialState extends ProductStates {}

class ProductLoadingState extends ProductStates {}

class ProductSuccessState extends ProductStates {

  List<ProductEntity>productEntities;
  ProductSuccessState({required this.productEntities});
}
class ProductErrorState extends ProductStates {
  Failure error;
  ProductErrorState({required this.error});
}

class AddToCartErrorState extends ProductStates {
  Failure error;
  AddToCartErrorState({required this.error});
}
class AddToCartLoadingState extends ProductStates {}
class AddToCartSuccessState extends ProductStates {
 AddToCartResponseEntity addProductsEntity;
  AddToCartSuccessState({required this.addProductsEntity});
}
class AddToCartInitialState extends ProductStates {}