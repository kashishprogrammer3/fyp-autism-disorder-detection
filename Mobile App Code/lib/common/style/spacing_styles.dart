

import 'package:flutter/material.dart';

import '../../utils/constants/sizes.dart';

class HkSpacingStyle {
  static const EdgeInsetsGeometry paddingWithAppBarHeight = EdgeInsets.only(
      top: HkSizes.appBarHeight,
      left: HkSizes.defaultSpace,
      bottom: HkSizes.defaultSpace,
      right: HkSizes.defaultSpace
  );

  static const EdgeInsetsGeometry paddingOfChatRoomScreen = EdgeInsets.only(
      left: HkSizes.defaultSpace,
      right: HkSizes.defaultSpace,
      bottom: HkSizes.defaultSpace,
      top: 0
  );
}
