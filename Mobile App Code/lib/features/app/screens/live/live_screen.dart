import 'package:autilyze/common/widgets/appbar/appbar.dart';
import 'package:autilyze/utils/constants/sizes.dart';
import 'package:autilyze/utils/constants/texts.dart';
import 'package:flutter/material.dart';

import '../../../../common/widgets/buttons/custom_button.dart';

class LiveScreen extends StatelessWidget {
  const LiveScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(HkSizes.defaultSpace),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              /// Title
              HkAppBar(
                centerTitle: true,
                title: Text(HkTexts.LiveScan, style: Theme.of(context).textTheme.headlineLarge),
                showBackArrow: true,
              ),

              const SizedBox(height: 20),

              /// Subtitle
               Text("Click to start scanning..", style: Theme.of(context).textTheme.bodyLarge),

              Spacer(),

              /// Rectangle Placeholder (camera box in future)
              Container(
                height: 400,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Color(0xFFE0E0E0),
                  border: Border.all(color: Colors.black54),
                  borderRadius: BorderRadius.circular(4),
                ),
              ),

              SizedBox(height: HkSizes.spaceBtwSections),

              /// Instruction
              Text(
                "please, Keep ur child's face straight and in frame",
                style: Theme.of(context).textTheme.bodyMedium,
                textAlign: TextAlign.center,
              ),

              Spacer(),

              /// Capture Button
              HkCustomButton(label: 'Capture', icon: Icons.camera_alt_outlined, onPressed: () {}),

              const SizedBox(height: HkSizes.spaceBtwItems),

              /// Submit Button
              HkCustomButton(label: HkTexts.LiveSubmitButton, icon: Icons.check, onPressed: () {}),
            ],
          ),
        ),
      ),
    );
  }
}
