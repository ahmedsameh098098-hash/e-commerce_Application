
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../core/failure/faileures.dart';
import '../../entity/category/CategoryOrBrandResponseEntity.dart';
import '../../repository/home_repository/home_repository.dart';
@injectable
class GetAllCategoryUseCase {

  HomeRepository homeRepository ;

  GetAllCategoryUseCase({required this.homeRepository});

  Future<Either<Failure,CategoryOrBrandResponseEntity>>invoke()async{
    return await homeRepository.getAllCategories();
  }
  }
