import 'package:autilyze/features/app/screens/home/widgets/home_appbar.dart';
import 'package:autilyze/utils/constants/sizes.dart';
import 'package:autilyze/utils/constants/texts.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import '../../../common/widgets/buttons/custom_button.dart';
import '../../../routes/routes.dart';
import 'home/widgets/card_with_image.dart';
import 'home/widgets/home_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          /// --- Custom AppBar ---
          const HkHomeAppBar(),

          /// --- Body takes full screen ---
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: HkSizes.defaultSpace),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: HkSizes.spaceBtwSections),

                  /// --- Card with Images ---
                  CardWithImage(),

                  SizedBox(height: HkSizes.spaceBtwSections),

                  /// --- Description Section ---
                  Text(HkTexts.HomeDescription, style: Theme.of(context).textTheme.headlineSmall),
                  const SizedBox(height: 8),

                  TextFormField(
                    decoration: const InputDecoration(
                      hintText: HkTexts.HomeWriteDescription,
                      border: UnderlineInputBorder(),
                    ),
                    maxLines: 2,
                  ),

                  SizedBox(height: HkSizes.spaceBtwSections),

                  /// --- Two Cards Row ---
                  HomeCards(),

                  const Spacer(), // pushes button to bottom
                  /// --- Start Diagnosis Button ---
                  HkCustomButton(
                    label: HkTexts.HomeStartDiagnosis,
                    icon: Iconsax.search_normal,
                    onPressed: () {
                    },
                  ),

                  const SizedBox(height: 8),

                  /// --- How it works? link ---
                  Center(
                    child: TextButton(
                      onPressed: () {
                        Get.toNamed(HkRoutes.help);
                      },
                      child: const Text(HkTexts.HomeHowItWorks, style: TextStyle(color: Colors.teal, fontSize: 16)),
                    ),
                  ),

                  const SizedBox(height: HkSizes.spaceBtwSections),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
