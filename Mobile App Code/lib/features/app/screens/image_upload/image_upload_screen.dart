import 'package:autilyze/features/app/screens/image_upload/widgets/upload_card.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

import 'package:autilyze/common/widgets/appbar/appbar.dart';
import 'package:autilyze/common/widgets/buttons/custom_button.dart';
import 'package:autilyze/utils/constants/sizes.dart';
import 'package:autilyze/utils/constants/texts.dart';

import '../../../../routes/routes.dart';

class UploadScreen extends StatelessWidget {
  const UploadScreen({super.key});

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
                title: Text(HkTexts.UploadImage, style: Theme.of(context).textTheme.headlineLarge),
                showBackArrow: true,
              ),

              const SizedBox(height: HkSizes.spaceBtwSections),

              /// Facial Image Card
              UploadCard(
                title: HkTexts.FaicalImage,
                subtitle: HkTexts.FacicalImageSubtitle,
                onFileChoose: () {
                  // TODO: handle facial image selection
                },
              ),

              const SizedBox(height: HkSizes.spaceBtwSections),

              /// Eye Tracking Image Card
              UploadCard(
                title: HkTexts.EyeTrackingImage,
                subtitle: HkTexts.EyeTrackingImageSubtitle,
                onFileChoose: () {
                  // TODO: handle eye tracking image selection
                },
              ),

              Spacer(),

              /// Submit Button
              HkCustomButton(
                label: HkTexts.LiveSubmitButton,
                icon: Iconsax.send1,
                onPressed: () {
                  Get.toNamed(HkRoutes.result);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

