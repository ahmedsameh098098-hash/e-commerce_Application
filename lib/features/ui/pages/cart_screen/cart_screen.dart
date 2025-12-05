import 'package:e_commerece_online_c13/core/di/di.dart';
import 'package:e_commerece_online_c13/domain/entity/cart/GetCartResponseEntity.dart';
import 'package:e_commerece_online_c13/features/ui/pages/cart_screen/cubit/cart_states.dart';
import 'package:e_commerece_online_c13/features/ui/pages/cart_screen/cubit/cart_view_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/utils/app_colors.dart';
import '../../widgets/cart_item.dart';
import '../../widgets/custom_badge.dart';
import '../../widgets/custom_txt.dart';

class CartScreen extends StatelessWidget {
  static const String routeName = "CartItems";


  CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: _customAppBar(context),
        body: BlocBuilder<CartViewModel, CartStates>(
            bloc: CartViewModel.get(context)..getItemCart(),
            builder: (context, state) {
              if (state is CartLoadingState) {
                return const Center(
                  child: CircularProgressIndicator(
                    color: AppColors.greenColor,
                  ),
                );
              } else if (state is CartErrorState) {
                return Center(
                  child: CustomTxt(
                    text: state.error.errorMessage,
                    fontColor: AppColors.redColor,
                  ),
                );
              } else if (state is CartSuccessState) {
                return Column(
                  children: [
                    Expanded(
                        child: ListView.builder(
                      itemCount: CartViewModel.get(context).getProductList.length,
                      itemBuilder: (context, index) {
                        return CartItem(getProductEntity: state.getCartResponseEntity.data!.products![index],);
                      },
                    )),
                    _buildCheckOut(context: context,price: state.getCartResponseEntity.data!.totalCartPrice!.toDouble() ),
                  ],
                );
              } else {
                return Container();
              }
            }));
  }

  Widget _buildCheckOut({required BuildContext context,required double price}) {

    return Padding(
      padding: EdgeInsets.only(bottom: 50.h, left: 16.w, right: 16.w),
      child: Row(
        children: [
          Column(
            children: [
              const CustomTxt(text: "Total Price"),
              CustomTxt(text: "$price", fontWeight: FontWeight.bold),
            ],
          ),
          SizedBox(
            width: 30.w,
          ),
          Expanded(
              child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primaryColor),
                  onPressed: () {
                    //todo: navigate to payment section
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      const CustomTxt(
                          text: "Check Out", fontColor: AppColors.whiteColor),
                      Icon(
                        Icons.arrow_forward,
                        color: AppColors.whiteColor,
                        size: 28.sp,
                      ),
                    ],
                  )))
        ],
      ),
    );
  }
}

PreferredSizeWidget _customAppBar(BuildContext context) {
  return AppBar(
    surfaceTintColor: Colors.transparent,
    toolbarHeight: 50.h,
    centerTitle: true,
    elevation: 0,
    title: const Text("Cart"),
    backgroundColor: Colors.transparent,
    foregroundColor: AppColors.primaryColor,
    titleTextStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(
        fontSize: 24.sp,
        fontWeight: FontWeight.w500,
        color: AppColors.primaryColor),
    actions: [
      IconButton(
        padding: EdgeInsets.zero,
        onPressed: () {},
        icon: Icon(
          Icons.search_outlined,
          size: 35.sp,
          color: AppColors.primaryColor,
        ),
      ),
      Padding(
        padding: EdgeInsets.only(right: 16.w),
        child: const CustomAppBarBadge(count: 5),
      ),
    ],
  );
}
