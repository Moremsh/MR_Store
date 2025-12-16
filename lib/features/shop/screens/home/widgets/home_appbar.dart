import 'package:ecommerce_app/common/shimmer/shimmer.dart';
import 'package:ecommerce_app/features/personalization/controllers/user_controller.dart';
import 'package:ecommerce_app/features/shop/screens/cart/cart_screen.dart';
import 'package:flutter/material.dart';

import '../../../../../common/appbar/appbar.dart';
import '../../../../../common/widgets/products/cart/cart_container.dart';
import '../../../../../utils/consts/texts.dart';
import 'package:get/get.dart';

class KHomeAppBar extends StatelessWidget {
  const KHomeAppBar({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(UserController());
    return KAppBar(
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(KTexts.homeAppbarTitle , style: Theme.of(context).textTheme.labelMedium!.apply(color: Colors.white),),
          Obx((){
              if(controller.profileLoading.value){
                return const KShimmerEffect(width: 80, height: 15);
              }else{
                return Text(controller.user.value.username , style: Theme.of(context).textTheme.labelSmall!.apply(color: Colors.white),);
              }

          }),
        ],
      ),
      actions: [
        kCartContainer(onPressed: ()=> Get.to(()=> CartScreen()),)
      ],
    );
  }
}
