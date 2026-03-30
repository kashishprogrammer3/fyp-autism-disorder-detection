import 'package:autilyze/utils/constants/texts.dart';
import 'package:flutter/material.dart';

import '../../../../../common/widgets/appbar/appbar.dart';

class HkHomeAppBar extends StatelessWidget {
  const HkHomeAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return HkAppBar(
      title: Text(HkTexts.HomeAppBarTitle, style: Theme.of(context).textTheme.headlineLarge),
      centerTitle: true,
    );
  }
}
