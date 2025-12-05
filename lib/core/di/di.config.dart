// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

import '../../data/repository/auth/auth_repository_impl.dart' as _i392;
import '../../data/repository/cart/get_cart_repository_impl.dart' as _i437;
import '../../data/repository/data_sources/remote_data_source/auth/auth_remote_data_source_impl.dart'
    as _i915;
import '../../data/repository/data_sources/remote_data_source/cart/get_cart_remote_data_source_impl.dart'
    as _i875;
import '../../data/repository/data_sources/remote_data_source/home/home_remote_data_source_impl.dart'
    as _i1019;
import '../../data/repository/home_repository/home_repository_impl.dart'
    as _i117;
import '../../domain/repository/auth/AuthRepository.dart' as _i149;
import '../../domain/repository/cart/get_cart_repository.dart' as _i305;
import '../../domain/repository/data_sources/remote_data_source/auth/auth_remote_data_source.dart'
    as _i551;
import '../../domain/repository/data_sources/remote_data_source/cart/get_cart_remote_data_source.dart'
    as _i1049;
import '../../domain/repository/data_sources/remote_data_source/home/home_remote_data_source.dart'
    as _i771;
import '../../domain/repository/home_repository/home_repository.dart' as _i97;
import '../../domain/use_case/auth/login_use_case.dart' as _i408;
import '../../domain/use_case/auth/register_use_case.dart' as _i1020;
import '../../domain/use_case/cart/delete_item_in_cart.dart' as _i553;
import '../../domain/use_case/cart/get_cart_use_case.dart' as _i12;
import '../../domain/use_case/cart/update_item_use_case.dart' as _i837;
import '../../domain/use_case/home/add_to_cart_use_case.dart' as _i503;
import '../../domain/use_case/home/get_all_brands_use_case.dart' as _i994;
import '../../domain/use_case/home/get_all_category_use_case.dart' as _i103;
import '../../domain/use_case/home/get_all_product_use_case.dart' as _i607;
import '../../features/ui/auth/login/cubit/login_view_model.dart' as _i245;
import '../../features/ui/auth/register/cubit/register_view_model.dart'
    as _i873;
import '../../features/ui/pages/cart_screen/cubit/cart_view_model.dart' as _i98;
import '../../features/ui/pages/home_screen/tabs/home_tab/category/home_tab_view_model.dart'
    as _i395;
import '../../features/ui/pages/home_screen/tabs/products_tab/cubit/product_tab_view_model.dart'
    as _i848;
import '../api/api_manager.dart' as _i1047;

extension GetItInjectableX on _i174.GetIt {
// initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(
      this,
      environment,
      environmentFilter,
    );
    gh.singleton<_i1047.ApiManager>(() => _i1047.ApiManager());
    gh.factory<_i551.AuthRemoteDataSource>(() =>
        _i915.AuthRemoteDataSourceImpl(apiManager: gh<_i1047.ApiManager>()));
    gh.factory<_i1049.GetCartRemoteDataSource>(() =>
        _i875.GetCartRemoteDataSourceImpl(apiManager: gh<_i1047.ApiManager>()));
    gh.factory<_i771.HomeRemoteDataSource>(() =>
        _i1019.HomeRemoteDataSourceImpl(apiManager: gh<_i1047.ApiManager>()));
    gh.factory<_i149.AuthRepository>(() => _i392.AuthRepositoryImpl(
        authRemoteDataSource: gh<_i551.AuthRemoteDataSource>()));
    gh.factory<_i305.GetCartRepository>(() => _i437.GetCartRepositoryImpl(
        getCartRemoteDataSource: gh<_i1049.GetCartRemoteDataSource>()));
    gh.factory<_i408.LoginUseCase>(
        () => _i408.LoginUseCase(authRepository: gh<_i149.AuthRepository>()));
    gh.factory<_i1020.RegisterUSeCase>(() =>
        _i1020.RegisterUSeCase(authRepository: gh<_i149.AuthRepository>()));
    gh.factory<_i245.LoginViewModel>(
        () => _i245.LoginViewModel(loginUseCase: gh<_i408.LoginUseCase>()));
    gh.factory<_i97.HomeRepository>(() => _i117.HomeRepositoryImpl(
        categoryRemoteDataSource: gh<_i771.HomeRemoteDataSource>()));
    gh.factory<_i873.RegisterViewModel>(() =>
        _i873.RegisterViewModel(registerUSeCase: gh<_i1020.RegisterUSeCase>()));
    gh.factory<_i12.GetCartUseCase>(() =>
        _i12.GetCartUseCase(getCartRepository: gh<_i305.GetCartRepository>()));
    gh.factory<_i553.DeleteInItemCartUseCase>(() =>
        _i553.DeleteInItemCartUseCase(
            getCartRepository: gh<_i305.GetCartRepository>()));
    gh.factory<_i837.UpdateCartUseCase>(() => _i837.UpdateCartUseCase(
        getCartRepository: gh<_i305.GetCartRepository>()));
    gh.factory<_i98.CartViewModel>(() => _i98.CartViewModel(
          getCartUseCase: gh<_i12.GetCartUseCase>(),
          deleteInItemCartUseCase: gh<_i553.DeleteInItemCartUseCase>(),
          updateCartUseCase: gh<_i837.UpdateCartUseCase>(),
        ));
    gh.factory<_i503.AddTOCartUseCase>(() =>
        _i503.AddTOCartUseCase(homeRepository: gh<_i97.HomeRepository>()));
    gh.factory<_i994.GetAllBrandsUseCase>(() =>
        _i994.GetAllBrandsUseCase(homeRepository: gh<_i97.HomeRepository>()));
    gh.factory<_i103.GetAllCategoryUseCase>(() =>
        _i103.GetAllCategoryUseCase(homeRepository: gh<_i97.HomeRepository>()));
    gh.factory<_i607.GetAllProductUseCase>(() =>
        _i607.GetAllProductUseCase(homeRepository: gh<_i97.HomeRepository>()));
    gh.factory<_i395.HomeTabViewModel>(() => _i395.HomeTabViewModel(
          getAllCategoryUseCase: gh<_i103.GetAllCategoryUseCase>(),
          getAllBrandsUseCase: gh<_i994.GetAllBrandsUseCase>(),
        ));
    gh.factory<_i848.ProductTabViewModel>(() => _i848.ProductTabViewModel(
          getAllProductUseCase: gh<_i607.GetAllProductUseCase>(),
          addTOCartUseCase: gh<_i503.AddTOCartUseCase>(),
        ));
    return this;
  }
}
