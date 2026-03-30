import 'package:flutter/cupertino.dart';

import '../../utils/constants/sizes.dart';

class HkBorderRadius {
  static BorderRadiusGeometry currentUserBorderRadius = const BorderRadius.only(
    bottomLeft: Radius.circular(HkSizes.borderRadiusLg),
    topLeft: Radius.circular(HkSizes.borderRadiusLg),
    topRight: Radius.circular(HkSizes.borderRadiusLg),
    bottomRight: Radius.zero,
  );

  static BorderRadiusGeometry targetUserBorderRadius = const BorderRadius.only(
    bottomLeft: Radius.zero,
    topLeft: Radius.circular(HkSizes.borderRadiusLg),
    topRight: Radius.circular(HkSizes.borderRadiusLg),
    bottomRight: Radius.circular(HkSizes.borderRadiusLg),
  );
}
