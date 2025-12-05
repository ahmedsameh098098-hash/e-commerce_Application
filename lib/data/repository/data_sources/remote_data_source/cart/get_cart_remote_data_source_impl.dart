

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dartz/dartz.dart';
import 'package:e_commerece_online_c13/core/api/api_constant.dart';
import 'package:e_commerece_online_c13/core/api/api_manager.dart';
import 'package:e_commerece_online_c13/core/cache/shared_preference_utils.dart';
import 'package:e_commerece_online_c13/core/failure/faileures.dart';
import 'package:e_commerece_online_c13/data/model/GetCartResponseDM.dart';
import 'package:e_commerece_online_c13/domain/entity/cart/GetCartResponseEntity.dart';
import 'package:e_commerece_online_c13/domain/repository/data_sources/remote_data_source/cart/get_cart_remote_data_source.dart';
import 'package:injectable/injectable.dart';
@Injectable(as:GetCartRemoteDataSource)
class GetCartRemoteDataSourceImpl implements GetCartRemoteDataSource{
  ApiManager apiManager;
  GetCartRemoteDataSourceImpl({required this.apiManager});
  @override
  Future<Either<Failure, GetCartResponseDm>> getCart() async{

    try {
      final List<ConnectivityResult> connectivityResult =
      await (Connectivity().checkConnectivity());
      if (connectivityResult.contains(ConnectivityResult.wifi) ||
          connectivityResult.contains(ConnectivityResult.mobile)) {
        var token =SharedPreferenceUtils.getData(key: "token");
        var response = await apiManager.getData(
          endPoint: ApiConstants.getCartEndPoint,
          headers:
            {
              "token": token,
            }

        );
        var getCartResponse = GetCartResponseDm.fromJson(response.data);
        if (response.statusCode! >= 200 && response.statusCode! < 300) {
          return Right(getCartResponse);
        } else {
          return Left(ServerError(errorMessage: getCartResponse.message!));
        }
      } else {
        return Left(NetworkError(errorMessage: "No Internet Connection"));
      }
    } catch (e) {
      return Left(ServerError(errorMessage: e.toString()));
    }
  }

  @override
  Future<Either<Failure, GetCartResponseDm>> deleteItemInCart(String productId) async{
    try {
      final List<ConnectivityResult> connectivityResult =
      await (Connectivity().checkConnectivity());
      if (connectivityResult.contains(ConnectivityResult.wifi) ||
          connectivityResult.contains(ConnectivityResult.mobile)) {
        var token =SharedPreferenceUtils.getData(key: "token");
        var response = await apiManager.deleteData(
            endPoint: "${ApiConstants.getCartEndPoint}/$productId",
            headers:
            {
              "token": token,
            }

        );
        var deleteItemInCartResponse = GetCartResponseDm.fromJson(response.data);
        if (response.statusCode! >= 200 && response.statusCode! < 300) {
          return Right(deleteItemInCartResponse);
        } else {
          return Left(ServerError(errorMessage: deleteItemInCartResponse.message!));
        }
      } else {
        return Left(NetworkError(errorMessage: "No Internet Connection"));
      }
    } catch (e) {
      return Left(ServerError(errorMessage: e.toString()));
    }
  }

  @override
  Future<Either<Failure, GetCartResponseEntity>> updateItemInCart(String productId, int count) async{

    try {
      final List<ConnectivityResult> connectivityResult =
      await (Connectivity().checkConnectivity());
      if (connectivityResult.contains(ConnectivityResult.wifi) ||
          connectivityResult.contains(ConnectivityResult.mobile)) {
        var token =SharedPreferenceUtils.getData(key: "token");
        var response = await apiManager.updateData(
            endPoint: "${ApiConstants.getCartEndPoint}/$productId",
            headers:
            {
              "token": token,
            },
            body: {
              "count": count.toString(),
        }

        );
        var updateItemInCartResponse = GetCartResponseDm.fromJson(response.data);
        if (response.statusCode! >= 200 && response.statusCode! < 300) {
          return Right(updateItemInCartResponse);
        } else {
          return Left(ServerError(errorMessage: updateItemInCartResponse.message!));
        }
      } else {
        return Left(NetworkError(errorMessage: "No Internet Connection"));
      }
    } catch (e) {
      return Left(ServerError(errorMessage: e.toString()));
    }

  }






}