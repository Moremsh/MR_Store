import 'package:ecommerce_app/common/appbar/appbar.dart';
import 'package:ecommerce_app/common/widgets/images/rounded_image.dart';
import 'package:ecommerce_app/common/widgets/products/product_card/product_card_horizontal.dart';
import 'package:ecommerce_app/common/widgets/texts/text_header.dart';
import 'package:ecommerce_app/utils/consts/image_strings.dart';
import 'package:ecommerce_app/utils/consts/sizes.dart';
import 'package:flutter/material.dart';
class Subcategoryscreen extends StatelessWidget {
  const Subcategoryscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: KAppBar(title: Text("Sports"),showBackArrow: true,),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(KSizes.defaultSpace),
          child: Column(
            children: [
              // Banner
              KRoundedImage(width: double.infinity,imageUrl: KImageStrings.banner4,applyImageRadius: true,),
              const SizedBox(height: KSizes.spaceBtwSections,),

              // Heading
              Column(
                children: [
                  KTextHeader(title: 'Sport Shirts', showBtn: true,onPressed: (){}, ),
                  const SizedBox(height: KSizes.spaceBtwItems,),

                  SizedBox(
                    height: 120,
                    child: ListView.separated(
                      itemBuilder: (_,index) => KProductCardHorizontal(),
                      separatorBuilder: (_, index) => const SizedBox(width: KSizes.spaceBtwSections,),
                      itemCount: 5,
                      scrollDirection: Axis.horizontal,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
