import 'package:flutter/material.dart';
import '../generated/app_localizations.dart';

class InfoGridSection extends StatelessWidget {
  const InfoGridSection({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: GridView.count(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        crossAxisCount: 2,
        mainAxisSpacing: 14,
        crossAxisSpacing: 14,
        childAspectRatio: 0.95,
        children: [
          _infoCard(
            context,
            title: AppLocalizations.of(context)!.age,
            imagePath: 'lib/images/age.png',
            bgColor: colorScheme.primary.withOpacity(0.12),
          ),
          _infoCard(
            context,
            title: AppLocalizations.of(context)!.height,
            imagePath: 'lib/images/height.png',
            bgColor: colorScheme.secondary.withOpacity(0.12),
          ),
          _infoCard(
            context,
            title: AppLocalizations.of(context)!.weight,
            imagePath: 'lib/images/weight.png',
            bgColor: colorScheme.primaryContainer.withOpacity(0.35),
          ),
          _infoCard(
            context,
            title: AppLocalizations.of(context)!.age,
            imagePath: 'lib/images/wh.png',
            bgColor: colorScheme.secondaryContainer.withOpacity(0.35),
          ),
        ],
      ),
    );
  }

  Widget _infoCard(
    BuildContext context, {
    required String title,
    required String imagePath,
    required Color bgColor,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(isDark ? 0.25 : 0.08),
            blurRadius: 10,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 🖼 Image
          Align(
            alignment: Alignment.topRight,
            child: Image.asset(
              imagePath,
              width: 46,
              height: 46,
              fit: BoxFit.contain,
            ),
          ),

          const Spacer(),

          // 📝 Title
          Text(
            title,
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: isDark
                  ? Colors.white.withOpacity(0.9)
                  : Colors.black.withOpacity(0.85),
            ),
          ),

          const SizedBox(height: 6),

          // 🔘 Read more
          Text(
            AppLocalizations.of(context)!.age,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: Theme.of(context).colorScheme.primary,
            ),
          ),
        ],
      ),
    );
  }
}
