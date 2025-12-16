import 'package:ecommerce_app/common/appbar/appbar.dart';
import 'package:ecommerce_app/utils/consts/sizes.dart';
import 'package:flutter/material.dart';

import '../../../../common/widgets/sortable/sortable_products.dart';
class AllProductScreen extends StatelessWidget {
  const AllProductScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: KAppBar(title: Text('Popular Products'),showBackArrow: true,),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(KSizes.defaultSpace),
          child: KSortableProducts(),
        ),
      ),
    );
  }
}

