import 'package:ecommerce_app/features/personalization/controllers/user_controller.dart';
import 'package:flutter/material.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';

import '../../utils/consts/image_strings.dart';
import '../widgets/images/circular_image.dart';
class KUserProfileTile extends StatelessWidget {
  const KUserProfileTile({
    super.key, this.onPressed,
  });

  final VoidCallback? onPressed ; 

  @override
  Widget build(BuildContext context) {
    final controller = UserController.instance;
    return ListTile(
      leading: KCircularImage(image: KImageStrings.user, padding: 0, width: 50, height: 50 ,fit: BoxFit.cover,),
      title: Text(controller.user.value.username , style: Theme.of(context).textTheme.headlineSmall!.copyWith(color: Colors.white),),
      subtitle: Text(controller.user.value.email , style: Theme.of(context).textTheme.bodyMedium!.copyWith(color: Colors.white), maxLines: 1,overflow: TextOverflow.ellipsis,),
      trailing: IconButton(onPressed: onPressed, icon: Icon(Iconsax.edit_copy, color: Colors.white,)),
    );
  }
}
