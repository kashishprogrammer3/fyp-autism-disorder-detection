import 'package:autilyze/routes/routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../../utils/constants/sizes.dart';

class HomeCards extends StatelessWidget {
  const HomeCards({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        /// Upload Card (Clickable)
        Expanded(
          child: InkWell(
            onTap: () {
              Get.toNamed(HkRoutes.upload);
            },
            borderRadius: BorderRadius.circular(12),
            child: Card(
              shape: RoundedRectangleBorder(
                side: const BorderSide(color: Colors.teal, width: 1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(HkSizes.spaceBtwItems),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: const [
                    Icon(Iconsax.import, size: HkSizes.iconLg, color: Colors.teal),
                    SizedBox(height: HkSizes.spaceBtwItems),
                    Text("Upload facial\nimage/video", textAlign: TextAlign.center, style: TextStyle(fontSize: 16)),
                  ],
                ),
              ),
            ),
          ),
        ),

        const SizedBox(width: HkSizes.spaceBtwItems),

        /// Live Scan Card (Clickable)
        Expanded(
          child: InkWell(
            onTap: () {
              Get.toNamed(HkRoutes.live);
            },
            borderRadius: BorderRadius.circular(12),
            child: Card(
              shape: RoundedRectangleBorder(
                side: const BorderSide(color: Colors.teal, width: 1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(HkSizes.spaceBtwItems),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: const [
                    Icon(Iconsax.scan, size: HkSizes.iconLg, color: Colors.teal),
                    SizedBox(height: HkSizes.spaceBtwItems),
                    Text("Live Scan", textAlign: TextAlign.center, style: TextStyle(fontSize: 18)),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
