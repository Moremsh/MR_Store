import 'package:ecommerce_app/utils/helpers/helpers_function.dart';
import 'package:flutter/material.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';

class kCartContainer extends StatelessWidget {
  const kCartContainer({
    super.key,
    required this.onPressed,
  });

  final VoidCallback onPressed ;

  @override
  Widget build(BuildContext context) {
    final dark = KHelperFunctions.isDarkMode(context);
    return Stack(
      children: [
        IconButton(onPressed: onPressed, icon: Icon(Iconsax.shopping_bag_copy, color: dark ? Colors.white : Colors.black,)),
        Positioned(
          right: 0,
          child: Container(
            width: 18,
            height: 18,
            decoration: BoxDecoration(
              color: Colors.black.withOpacity(0.6),
              borderRadius: BorderRadius.circular(100),
            ),
            child: Center(
              child: Text("2" , style: Theme.of(context).textTheme.labelLarge!.apply(color: Colors.white, fontSizeFactor: 0.8),),
            ),
          ),
        ),
      ],
    );
  }
}
