import 'package:autilyze/utils/helpers/helpers_functions.dart';
import 'package:flutter/material.dart';

import '../../../../../utils/constants/sizes.dart';

class HelpSection extends StatelessWidget {
  final String title;
  final List<(String, IconData)> faqs;

  const HelpSection({
    super.key,
    required this.title,
    required this.faqs,
  });

  @override
  Widget build(BuildContext context) {
    final isDarkMode =  HkHelperFunctions.isDarkMode(context);
    return Card(
      color: isDarkMode ? Colors.black : const Color(0xFFF9F6ED),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: const BorderSide(color: Colors.black12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(HkSizes.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// Section Title
            Text(title, style: Theme.of(context).textTheme.titleMedium),

            const SizedBox(height: HkSizes.sm),

            /// FAQ Items
            ...faqs.map((faq) => ExpansionTile(
              leading: Icon(faq.$2, color: Colors.teal),
              title: Text(faq.$1, style: Theme.of(context).textTheme.bodyLarge),
              children: [
                Padding(
                  padding: const EdgeInsets.all(HkSizes.md),
                  child: Text(
                    "Answer coming soon...",
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                )
              ],
            )),
          ],
        ),
      ),
    );
  }
}