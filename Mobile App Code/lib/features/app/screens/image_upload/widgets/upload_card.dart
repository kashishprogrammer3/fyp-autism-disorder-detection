import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../../utils/constants/sizes.dart';

class UploadCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final VoidCallback onFileChoose;

  const UploadCard({required this.title, required this.subtitle, required this.onFileChoose});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 1,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(HkSizes.cardRadiusLg),
        side: const BorderSide(color: Colors.black12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(HkSizes.defaultSpace),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// Title
            Text(title, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: HkSizes.spaceBtwItems / 2),

            /// Subtitle
            Text(subtitle, style: Theme.of(context).textTheme.bodySmall),
            const SizedBox(height: HkSizes.spaceBtwSections),

            /// Placeholder box
            Container(
              height: 120,
              width: double.infinity,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.black26, style: BorderStyle.solid),
                borderRadius: BorderRadius.circular(HkSizes.cardRadiusSm),
              ),
              child: const Center(
                child: Text("📤 Drag/drop or click to upload", style: TextStyle(color: Colors.black54)),
              ),
            ),

            const SizedBox(height: HkSizes.spaceBtwItems),

            /// Choose File Button
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: onFileChoose,
                icon: const Icon(Iconsax.document_upload),
                label: const Text("Choose File"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}