import 'package:autilyze/features/app/screens/help/widgets/help_section.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:autilyze/utils/constants/sizes.dart';
import 'package:autilyze/common/widgets/appbar/appbar.dart';

class HelpScreen extends StatelessWidget {
  const HelpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(HkSizes.defaultSpace),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// App Bar
              HkAppBar(
                title: Text("Help", style: Theme.of(context).textTheme.headlineLarge),
                centerTitle: true,
                showBackArrow: true,
              ),
              const SizedBox(height: HkSizes.spaceBtwSections),

              /// FAQ Sections
              Expanded(
                child: ListView(
                  children: const [
                    /// Section 1: Getting Started
                    HelpSection(
                      title: "Getting Started",
                      faqs: [
                        ("How to create an Account?", Iconsax.user_add),
                        ("What are the basic features of Autilyze?", Iconsax.info_circle),
                        ("Is my data secure?", Iconsax.shield_tick),
                      ],
                    ),

                    SizedBox(height: HkSizes.spaceBtwSections),

                    /// Section 2: Using Basic Features
                    HelpSection(
                      title: "Using Basic Features",
                      faqs: [
                        ("How does Autilyze diagnosis work?", Iconsax.activity),
                        ("Can I view my past results?", Iconsax.document_text),
                        ("How accurate is the AI diagnosis?", Iconsax.airdrop),
                      ],
                    ),

                    SizedBox(height: HkSizes.spaceBtwSections),

                    /// Section 3: Technical Support
                    HelpSection(
                      title: "Technical Support",
                      faqs: [
                        ("What do I do if my app crashes?", Iconsax.warning_2),
                        ("How can I update my personal info?", Iconsax.profile_circle),
                        ("How can I reset my password?", Iconsax.lock),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Reusable Help Section Widget
