

import 'package:e_commerece_online_c13/core/failure/faileures.dart';
import 'package:e_commerece_online_c13/domain/entity/category/CategoryOrBrandResponseEntity.dart';

class HomeTabStates{}

class CategoryInitialState extends HomeTabStates {}

class CategoryLoadingState extends HomeTabStates {}
class CategorySuccessState extends HomeTabStates {
  final List<CategoryOrBrandEntity> categories;
  CategorySuccessState({required this.categories});

}
class CategoryErrorState extends HomeTabStates {
  final Failure error;
  CategoryErrorState({required this.error});
}


class BrandInitialState extends HomeTabStates {}
class BrandLoadingState extends HomeTabStates {}
class BrandSuccessState extends HomeTabStates {
  final List<CategoryOrBrandEntity> brands;
  BrandSuccessState({required this.brands});
}
class BrandErrorState extends HomeTabStates {
  final Failure error;
  BrandErrorState({required this.error});
}