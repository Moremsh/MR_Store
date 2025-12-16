import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../../common/widgets/custom_shapes/containers/vertical_image_text.dart';
import '../../../../../utils/consts/image_strings.dart';
import '../../../../../utils/consts/sizes.dart';
import '../../sub_category/SubCategoryScreen.dart';
class CategoryList extends StatelessWidget {
  const CategoryList({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 105 ,
      child: ListView.builder(
        padding: EdgeInsets.only(left: KSizes.defaultSpace),
        itemCount: 7 ,
        shrinkWrap: true,
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) => kVerticalImageText(title: "Shoes & Sneakers", image: KImageStrings.shoeIcon,onTap: ()=> Get.to(() => Subcategoryscreen()),),
      ),
    );
  }
}