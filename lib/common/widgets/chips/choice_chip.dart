import 'package:ecommerce_app/common/widgets/custom_shapes/containers/circle_container.dart';
import 'package:ecommerce_app/utils/helpers/helpers_function.dart';
import 'package:flutter/material.dart';
class kChoiceChip extends StatelessWidget {
  const kChoiceChip({
    super.key,
    required this.title,
    required this.selected,
    this.onSelected,
  });

  final String title ;
  final bool selected ;
  final void Function(bool)? onSelected ;

  @override
  Widget build(BuildContext context) {
    final isColor = KHelperFunctions.getColor(title) != null ;
    return Theme(
      data: Theme.of(context).copyWith(canvasColor: Colors.transparent),
      child: ChoiceChip(
        label: isColor ? const SizedBox() : Text(title),
        selected: selected,
        onSelected: onSelected,
        labelStyle: TextStyle(color: selected ? Colors.white : null ),
        padding:  isColor ? const EdgeInsets.all(0) : null,
        avatar: isColor ?
          kCircleContainer(width: 50, height: 50,backGroundColor: KHelperFunctions.getColor(title)!,) : null,

        shape: isColor ? const CircleBorder() : null,
        labelPadding: isColor ? const EdgeInsets.all(0) : null,
        backgroundColor: isColor ? KHelperFunctions.getColor(title) : null,
      ),
    );
  }
}
