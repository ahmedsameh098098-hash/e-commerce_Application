
import 'package:e_commerece_online_c13/domain/entity/category/CategoryOrBrandResponseEntity.dart';
import 'package:e_commerece_online_c13/domain/use_case/home/get_all_brands_use_case.dart';
import 'package:e_commerece_online_c13/domain/use_case/home/get_all_category_use_case.dart';
import 'package:e_commerece_online_c13/features/ui/pages/home_screen/tabs/home_tab/category/home_tab_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
@injectable
class HomeTabViewModel extends Cubit<HomeTabStates>{
  GetAllCategoryUseCase getAllCategoryUseCase;
  GetAllBrandsUseCase getAllBrandsUseCase;
  HomeTabViewModel({required this.getAllCategoryUseCase, required this.getAllBrandsUseCase}):super (CategoryInitialState());
List<CategoryOrBrandEntity>categoriesList=[];
List<CategoryOrBrandEntity>brandsList=[];
  void getAllCategories()async {
    emit(CategoryLoadingState());

    var either= await getAllCategoryUseCase.invoke();

    either.fold((error)=>emit(CategoryErrorState(error: error)),

        (response){
      categoriesList=response.data!;
      emit(CategorySuccessState(categories: response.data!));
    }

    );
  }
  void getAllBrand()async {
    emit(CategoryLoadingState());

    var either= await getAllBrandsUseCase.invoke();

    either.fold((error)=>emit(BrandErrorState(error: error)),

        (response){
      brandsList=response.data!;
      emit(BrandSuccessState(brands: response.data!));
    }

    );
  }
}