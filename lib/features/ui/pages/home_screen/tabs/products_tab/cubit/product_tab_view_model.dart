import 'package:dartz/dartz.dart';
import 'package:e_commerece_online_c13/domain/entity/category/ProductResponseEntity.dart';
import 'package:e_commerece_online_c13/domain/use_case/home/add_to_cart_use_case.dart';
import 'package:e_commerece_online_c13/domain/use_case/home/get_all_product_use_case.dart';
import 'package:e_commerece_online_c13/features/ui/pages/home_screen/tabs/products_tab/cubit/product_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
@injectable
class ProductTabViewModel extends Cubit<ProductStates> {
  GetAllProductUseCase getAllProductUseCase;
  AddTOCartUseCase addTOCartUseCase;

  ProductTabViewModel({required this.getAllProductUseCase,required this.addTOCartUseCase})
      : super(ProductInitialState());
  List<ProductEntity> productsList = [];
  int numberOfCartItems = 0;

  static ProductTabViewModel get(context) => BlocProvider.of<ProductTabViewModel>(context);

  void getAllProducts() async {
    emit(ProductLoadingState());
    var either = await getAllProductUseCase.invoke();

    either.fold((error) => emit(ProductErrorState(error: error)), (response) {
      productsList = response.data!;
      emit(ProductSuccessState(productEntities: productsList));
    });
  }


  void addToCart(String productId) async {
    emit(AddToCartLoadingState());
    var either = await addTOCartUseCase.invoke(productId);

    either.fold((error) => emit(AddToCartErrorState(error: error)), (response) {
     numberOfCartItems =response.numOfCartItems!.toInt();
      emit(AddToCartSuccessState(addProductsEntity:response));
    });
  }
}
