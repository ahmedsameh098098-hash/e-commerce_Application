

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dartz/dartz.dart';
import 'package:e_commerece_online_c13/core/api/api_manager.dart';
import 'package:e_commerece_online_c13/core/cache/shared_preference_utils.dart';
import 'package:e_commerece_online_c13/core/failure/faileures.dart';
import 'package:e_commerece_online_c13/data/model/AddToCartResponseDM.dart';
import 'package:e_commerece_online_c13/data/model/CategoryOrBrandResponseDM.dart';
import 'package:e_commerece_online_c13/data/model/ProductResponseDM.dart';
import 'package:e_commerece_online_c13/domain/entity/cart/AddTOCartResponseEntity.dart';
import 'package:e_commerece_online_c13/domain/entity/category/CategoryOrBrandResponseEntity.dart';
import 'package:e_commerece_online_c13/domain/entity/category/ProductResponseEntity.dart';
import 'package:injectable/injectable.dart';

import '../../../../../core/api/api_constant.dart';
import '../../../../../core/api/api_manager.dart';
import '../../../../../domain/repository/data_sources/remote_data_source/home/home_remote_data_source.dart';
@Injectable(as:HomeRemoteDataSource)
class HomeRemoteDataSourceImpl implements HomeRemoteDataSource{
  ApiManager apiManager;
  HomeRemoteDataSourceImpl({required this.apiManager});
  @override
  Future<Either<Failure, CategoryOrBrandResponseDm>> getAllCategories() async{

      try {
        final List<ConnectivityResult> connectivityResult =
        await (Connectivity().checkConnectivity());
        if (connectivityResult.contains(ConnectivityResult.wifi) ||
            connectivityResult.contains(ConnectivityResult.mobile)) {
          var response = await apiManager.getData(
            endPoint: ApiConstants.categoryEndPoint,

          );
          var categoryResponse = CategoryOrBrandResponseDm.fromJson(response.data);
          if (response.statusCode! >= 200 && response.statusCode! < 300) {
            return Right(categoryResponse);
          } else {
            return Left(ServerError(errorMessage: categoryResponse.message!));
          }
        } else {
          return Left(NetworkError(errorMessage: "No Internet Connection"));
        }
      } catch (e) {
        return Left(ServerError(errorMessage: e.toString()));
      }
    }

  @override
  Future<Either<Failure, CategoryOrBrandResponseEntity>> getAllBrands()async {
    try {
      final List<ConnectivityResult> connectivityResult =
      await (Connectivity().checkConnectivity());
      if (connectivityResult.contains(ConnectivityResult.wifi) ||
          connectivityResult.contains(ConnectivityResult.mobile)) {
        var response = await apiManager.getData(
          endPoint: ApiConstants.brandEndPoint,

        );
        var brandResponse = CategoryOrBrandResponseDm.fromJson(response.data);
        if (response.statusCode! >= 200 && response.statusCode! < 300) {
          return Right(brandResponse);
        } else {
          return Left(ServerError(errorMessage: brandResponse.message!));
        }
      } else {
        return Left(NetworkError(errorMessage: "No Internet Connection"));
      }
    } catch (e) {
      return Left(ServerError(errorMessage: e.toString()));
    }
  }

  @override
  Future<Either<Failure, ProductResponseDm>> getAlProducts() async{
    try {
      final List<ConnectivityResult> connectivityResult =
      await (Connectivity().checkConnectivity());
      if (connectivityResult.contains(ConnectivityResult.wifi) ||
          connectivityResult.contains(ConnectivityResult.mobile)) {
        var response = await apiManager.getData(
          endPoint: ApiConstants.productEndPoint,

        );
        var productResponse = ProductResponseDm.fromJson(response.data);
        if (response.statusCode! >= 200 && response.statusCode! < 300) {
          return Right(productResponse);
        } else {
          return Left(ServerError(errorMessage: productResponse.messaga!));
        }
      } else {
        return Left(NetworkError(errorMessage: "No Internet Connection"));
      }
    } catch (e) {
      return Left(ServerError(errorMessage: e.toString()));
    }
  }

  @override
  Future<Either<Failure, AddToCartResponseDm>> addProductsToCart({required String productId}) async{

    try {
      final List<ConnectivityResult> connectivityResult =
      await (Connectivity().checkConnectivity());
      if (connectivityResult.contains(ConnectivityResult.wifi) ||
          connectivityResult.contains(ConnectivityResult.mobile)) {
        var token=SharedPreferenceUtils.getData(key: "token");
        var response = await apiManager.postData(
          endPoint: ApiConstants.addToCartEndPoint,
          body: {
            "productId":productId,
          },
          headers: {
            "token":token
          }
        );
        var addToCartResponse = AddToCartResponseDm.fromJson(response.data);
        if (response.statusCode! >= 200 && response.statusCode! < 300) {
          return Right(addToCartResponse);
        } else {
          return Left(ServerError(errorMessage: addToCartResponse.message!));
        }
      } else {
        return Left(NetworkError(errorMessage: "No Internet Connection"));
      }
    } catch (e) {
      return Left(ServerError(errorMessage: e.toString()));
    }

  }



  }



