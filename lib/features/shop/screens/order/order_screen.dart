import 'package:ecommerce_app/common/appbar/appbar.dart';
import 'package:ecommerce_app/features/shop/screens/order/widgets/order_item_list.dart';
import 'package:ecommerce_app/utils/consts/sizes.dart';
import 'package:flutter/material.dart';

class OrderScreen extends StatelessWidget {
  const OrderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: KAppBar(title: Text('Orders' , style: Theme.of(context).textTheme.headlineSmall,), showBackArrow: true,),

      body: Padding(
        padding: EdgeInsets.all(KSizes.defaultSpace),

        // Orders
        child: KOrderItemList(),
      ),
    );
  }
}
