import 'package:ecommerce_app/common/widgets/texts/text_header.dart';
import 'package:ecommerce_app/features/shop/screens/product_details/widgets/bottom_add_to_cart.dart';
import 'package:ecommerce_app/features/shop/screens/product_details/widgets/product_attributes.dart';
import 'package:ecommerce_app/features/shop/screens/product_details/widgets/product_image_slider.dart';
import 'package:ecommerce_app/features/shop/screens/product_details/widgets/product_meta_data.dart';
import 'package:ecommerce_app/features/shop/screens/product_details/widgets/rating_and_share.dart';
import 'package:ecommerce_app/utils/consts/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:readmore/readmore.dart';

import '../product_reviews/product_review_screen.dart';

class ProductDetails extends StatelessWidget {
  const ProductDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: KBottomAddToCart(),
      body: SingleChildScrollView(
        child: Column(
          children: [

            // Product Image Slider
            kProductImageSlider(),


            Padding(
              padding: const EdgeInsets.only(right: KSizes.defaultSpace,left: KSizes.defaultSpace, bottom: KSizes.defaultSpace),
              child: Column(
                children: [
                  // Rating & Share
                  kRatingAndShareIcon(),

                  // Price , title , Status & Brand
                  kProductMetaData(),

                  // Attributes
                  kProductAttributes(),
                  const SizedBox(height: KSizes.spaceBtwSections,),

                  // CheckoutBtn
                  SizedBox(width: double.infinity ,child: ElevatedButton(onPressed: (){}, child: Text('Check Out'))),
                  const SizedBox(height: KSizes.spaceBtwSections,),

                  // Description
                  KTextHeader(title: "Description"),
                  const SizedBox(height: KSizes.spaceBtwItems,),
                  const ReadMoreText(
                    'This is a description for Blue Nike Sleeve less vest. There are more things that can be added but i am just practicing and nothing else . ',
                    trimLines: 2 ,
                    trimMode: TrimMode.Line,
                    moreStyle: TextStyle(fontSize: 14 , fontWeight: FontWeight.w700),
                    lessStyle: TextStyle(fontSize: 14 , fontWeight: FontWeight.w700),
                  ),

                  // Reviews
                  Divider(),
                  const SizedBox(height: KSizes.spaceBtwItems,),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const KTextHeader(title: "Reviews (199)",),
                      IconButton(onPressed: ()=> Get.to( ()=> ProductReviewScreen()), icon: const Icon(Icons.keyboard_arrow_right_rounded,))

                    ],
                  )
                ],
              ),
            ),


          ],
        ),
      ),
    );
  }
}


