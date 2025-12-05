import 'package:e_commerece_online_c13/core/di/di.dart';
import 'package:e_commerece_online_c13/core/utils/app_colors.dart';
import 'package:e_commerece_online_c13/core/utils/flutter_toast.dart';
import 'package:e_commerece_online_c13/features/ui/pages/home_screen/tabs/home_tab/category/home_tab_view_model.dart';
import 'package:e_commerece_online_c13/features/ui/pages/home_screen/tabs/products_tab/cubit/product_states.dart';
import 'package:e_commerece_online_c13/features/ui/pages/home_screen/tabs/products_tab/cubit/product_tab_view_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../core/utils/app_routes.dart';
import '../../../../widgets/product_tab_item.dart';

class ProductsTab extends StatelessWidget {

 ProductTabViewModel viewModel=getIt<ProductTabViewModel>();
  ProductsTab({super.key});
  @override
  Widget build(BuildContext context) {
    return BlocListener<ProductTabViewModel, ProductStates>(
      listener: (context,state){

        if (state is AddToCartSuccessState){
          ToastMessage.toastMsg(
              msg: "Added To Cart Successfully",
              backgroundColor: AppColors.blueColor,
              textColor:AppColors.whiteColor );
        }  else if (state is AddToCartErrorState){
          ToastMessage.toastMsg(
              msg: state.error.errorMessage,
              backgroundColor: AppColors.primaryColor,
              textColor:AppColors.whiteColor );
        }else if (state is AddToCartLoadingState){

          Center(child: CircularProgressIndicator(color:AppColors.blueColor));
        }

      },
  child: BlocBuilder<ProductTabViewModel, ProductStates>(
      bloc:viewModel..getAllProducts(),
      builder: (context, state) {
        return SafeArea(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                    child: GridView.builder(
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          childAspectRatio: 2 / 3.2.h,
                          crossAxisSpacing: 16.w,
                          mainAxisSpacing: 16.h),
                      itemCount: 10,
                      itemBuilder: (context, index) {
                        return InkWell(
                          onTap: () {
                            Navigator.pushNamed(context,
                                AppRoutes.productRoute,arguments: viewModel.productsList[index]);
                          },
                          child: viewModel.productsList.isNotEmpty? ProductTabItem(products:viewModel.productsList[index],):
                          Center(child: CircularProgressIndicator(color:AppColors.blueColor,),),
                        );
                      },
                    ))
              ],
            ));
      },
    ),
);
  }
}
