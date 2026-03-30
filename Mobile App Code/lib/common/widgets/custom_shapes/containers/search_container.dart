


import 'package:flutter/material.dart';
import '../../../../utils/constants/colors.dart';
import '../../../../utils/constants/sizes.dart';
import '../../../../utils/helpers/helpers_functions.dart';

class HkSearchContainer extends StatelessWidget {
  const HkSearchContainer({
    super.key,
    required this.text,
    this.prefixIcon,
    this.showBackground = true,
    this.showBorder = false,
    this.onTap,
    this.padding = const EdgeInsets.symmetric(horizontal: HkSizes.defaultSpace),
    this.suffixIcon,
    this.controller,
    this.focusNode
  });

  final String text;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final bool showBackground, showBorder;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry padding;
  final TextEditingController? controller;
  final FocusNode? focusNode;



  @override
  Widget build(BuildContext context) {
    final dark = HkHelperFunctions.isDarkMode(context);
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: padding,
        child: Container(
            width: HkHelperFunctions.screenWidth(),
            padding: onTap != null ? const EdgeInsets.all(HkSizes.md) : null,
            decoration: BoxDecoration(
                color: showBackground ? dark ? HkColors.dark : HkColors.light : Colors.transparent ,
                borderRadius: BorderRadius.circular(HkSizes.borderRadiusLg),
                border: showBorder ? Border.all(color: HkColors.grey) : null
            ),
            child: onTap == null ? Material(
              child: TextFormField(
                controller:controller,
                focusNode: focusNode,
                onTap: onTap,
                decoration: InputDecoration(
                  prefixIcon: prefixIcon,
                  suffixIcon: suffixIcon,
                  hintText: text,
                  hintStyle: Theme.of(context).textTheme.bodySmall
                ),
              ),
            )
                :
             Row(
              children: [
                prefixIcon!,
                const SizedBox(width: HkSizes.spaceBtwItems,),
                Text(text, style: Theme.of(context).textTheme.bodySmall,)

              ],
            )
        ),
      ),
    );
  }
}