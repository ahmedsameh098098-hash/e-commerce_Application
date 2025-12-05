

import 'package:dartz/dartz.dart';
import 'package:e_commerece_online_c13/domain/entity/cart/GetCartResponseEntity.dart';
import 'package:e_commerece_online_c13/domain/use_case/cart/delete_item_in_cart.dart';
import 'package:e_commerece_online_c13/domain/use_case/cart/get_cart_use_case.dart';
import 'package:e_commerece_online_c13/domain/use_case/cart/update_item_use_case.dart';
import 'package:e_commerece_online_c13/features/ui/pages/cart_screen/cubit/cart_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class CartViewModel extends Cubit<CartStates>{
GetCartUseCase getCartUseCase;
DeleteInItemCartUseCase deleteInItemCartUseCase;
UpdateCartUseCase updateCartUseCase;
  CartViewModel({required this.getCartUseCase,required this.deleteInItemCartUseCase,required this.updateCartUseCase}): super ((CartInitialState()));

  List<GetProductEntity>getProductList=[];
  static CartViewModel get(context) => BlocProvider.of<CartViewModel>(context);
  void getItemCart()async{

    emit(CartLoadingState());
    var either= await getCartUseCase.invoke();
    either.fold((error)=>emit(CartErrorState(error: error)),

        (response){
      getProductList=response.data!.products!;
      emit(CartSuccessState(getCartResponseEntity:response));
        }
    );
  }
  void deleteItemCart(String productId)async{


    var either= await deleteInItemCartUseCase.invoke(productId);
    either.fold((error)=>emit(DeleteErrorState(error: error)),

        (response){
      emit(CartSuccessState(getCartResponseEntity:response));
        }
    );
  }
  void updateItemCart(String productId,int count )async{


    var either= await updateCartUseCase.invoke(productId,count);
    either.fold((error)=>emit(UpdateErrorState(error: error)),

        (response){
      emit(CartSuccessState(getCartResponseEntity:response));
        }
    );
  }
}