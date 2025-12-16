import 'package:ecommerce_app/features/auth/controllers/signup/signup_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';

import '../../../../../../utils/consts/colors.dart';
import '../../../../../../utils/consts/texts.dart';
class kTermsAndPolicies extends StatelessWidget {
  const kTermsAndPolicies({
    super.key,
    required this.dark,
  });

  final bool dark;

  @override
  Widget build(BuildContext context) {
    final controller = SignupController.instance ;
    return Row(
      children: [
        Obx(()=> Checkbox(value: controller.privacyPolicy.value, onChanged: (value) => controller.privacyPolicy.value = !controller.privacyPolicy.value)),
        Expanded(
          child: Text.rich(
            overflow: TextOverflow.ellipsis,
            maxLines: 2,
            TextSpan(
                children: [
                  TextSpan(text: '${KTexts.iAgreeTo} ', style: Theme.of(context).textTheme.bodySmall,),
                  TextSpan(text: KTexts.privacyPolicy, style: Theme.of(context).textTheme.bodyMedium!.apply(
                    color: dark ? Colors.white : KColors.primaryColor,
                    decoration: TextDecoration.underline ,
                    decorationColor: dark ? Colors.white : KColors.primaryColor ,
                  )),
                  TextSpan(text: ' ${KTexts.and} ' , style: Theme.of(context).textTheme.bodySmall,),
                  TextSpan(text: KTexts.termsOfUse, style: Theme.of(context).textTheme.bodyMedium!.apply(
                    color: dark ? Colors.white : KColors.primaryColor,
                    decoration: TextDecoration.underline ,
                    decorationColor: dark ? Colors.white : KColors.primaryColor ,
                  )),
                ]
            ),
          ),
        ),
      ],
    );
  }
}