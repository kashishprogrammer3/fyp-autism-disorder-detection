import 'package:flutter/material.dart';

import '../../../../../utils/constants/images_strings.dart';
import '../../../../../utils/constants/sizes.dart';

class CardWithImage extends StatelessWidget {
  const CardWithImage({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(HkSizes.spaceBtwItems),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Image.asset(HkImages.scan, height: 100, width: 100, fit: BoxFit.contain),
            Image.asset(HkImages.eye, height: 100, width: 100, fit: BoxFit.contain),
          ],
        ),
      ),
    );
  }
}