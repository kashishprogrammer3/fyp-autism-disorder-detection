import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

import 'package:autilyze/common/widgets/appbar/appbar.dart';
import 'package:autilyze/common/widgets/buttons/custom_button.dart';
import 'package:autilyze/utils/constants/sizes.dart';
import 'package:autilyze/utils/constants/texts.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(HkSizes.defaultSpace),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              /// Title
              HkAppBar(
                centerTitle: true,
                title: Text(
                  HkTexts.DiagnosisResults,
                  style: Theme.of(context).textTheme.headlineLarge,
                ),
                showBackArrow: true,
              ),

              const SizedBox(height: HkSizes.spaceBtwSections),

              /// Card container for results
              Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(HkSizes.cardRadiusLg),
                ),
                elevation: 1,
                child: Padding(
                  padding: const EdgeInsets.all(HkSizes.defaultSpace),
                  child: Column(
                    children: [
                      /// Section Title
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          HkTexts.ScanneddiagnosedImage,
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                      ),

                      const SizedBox(height: HkSizes.spaceBtwItems),

                      /// Image placeholders (future scanned images)
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: List.generate(
                          3,
                              (index) => Container(
                            height: 60,
                            width: 60,
                            decoration: BoxDecoration(
                              color: Colors.grey.shade300,
                              borderRadius: BorderRadius.circular(HkSizes.cardRadiusSm),
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: HkSizes.spaceBtwSections),

                      /// Result Label (Likely Positive/Negative)
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: HkSizes.md,
                          vertical: HkSizes.sm,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.teal.shade100,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: const [
                            Icon(Icons.check_circle, color: Colors.teal),
                            SizedBox(width: 8),
                            Text(
                              "Likely Positive",
                              style: TextStyle(
                                color: Colors.teal,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: HkSizes.spaceBtwSections),

                      const Divider(),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: HkSizes.spaceBtwSections),

              /// Share + Save buttons row
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () {
                        // TODO: Share logic
                      },
                      icon: const Icon(Iconsax.share),
                      label: const Text("Share"),
                    ),
                  ),
                  const SizedBox(width: HkSizes.spaceBtwItems),
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () {
                        // TODO: Save logic
                      },
                      icon: const Icon(Iconsax.save_2),
                      label: const Text("Save"),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.teal,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: HkSizes.spaceBtwSections),

              /// Recommendations
              Text(
                "Recommendations:",
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: HkSizes.sm),
              const Divider(),
              const Divider(),
              const Divider(),
              const Divider(),

              const Spacer(),

              /// Scan Again button
              HkCustomButton(
                label: "Scan Again",
                icon: Iconsax.scan,
                onPressed: () {
                  // TODO: Go back to scan
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
