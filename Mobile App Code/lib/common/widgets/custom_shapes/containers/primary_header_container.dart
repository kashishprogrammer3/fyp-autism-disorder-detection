


import 'package:flutter/cupertino.dart';

import '../../../../utils/constants/colors.dart';
import '../../../../utils/helpers/helpers_functions.dart';
import 'circular_container.dart';

class HkPrimaryHeaderContainer extends StatelessWidget {

   const HkPrimaryHeaderContainer({
    super.key, required this.child,
  });
   final Widget child;
  @override
  Widget build(BuildContext context) {
    final isDark = HkHelperFunctions.isDarkMode(context);
    return Container(

      padding:  const EdgeInsets.all(0),
      child: Stack(
        children: [
          /// Background Custom Shapes
          // Positioned(top: -150, left: -250, child: HkCircularContainer(backgroundColor: HkColors.primary.withOpacity(0.1))),
          Positioned(top: 85, left: -200,child: HkCircularContainer(backgroundColor: isDark ? HkColors.textWhite.withOpacity(0.1) : HkColors.primary.withValues(alpha: 0.1), height: 300, width: 300)),
          Positioned(top: -150, right: -250, child: HkCircularContainer(backgroundColor: HkColors.primary.withOpacity(1))),
          child
        ],
      ),
    );
  }
}