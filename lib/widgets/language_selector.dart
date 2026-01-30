import 'package:flutter/material.dart';
import 'package:nutrition_app/providers/locale_providers.dart';
import 'package:provider/provider.dart';
import '../generated/app_localizations.dart';

class LanguageSelector extends StatelessWidget {
  const LanguageSelector({super.key});

  @override
  Widget build(BuildContext context) {
    final localeProvider = Provider.of<LocaleProvider>(context, listen: true);

    return Column(
      children: [
        Text(
          AppLocalizations.of(context)!.welcome,
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {
                localeProvider.setLocale(const Locale('en'));
              },
              child: const Text("English"),
            ),
            const SizedBox(width: 12),
            ElevatedButton(
              onPressed: () {
                localeProvider.setLocale(const Locale('si'));
              },
              child: const Text("සිංහල"),
            ),
            const SizedBox(width: 12),
            ElevatedButton(
              onPressed: () {
                localeProvider.setLocale(const Locale('ta'));
              },
              child: const Text("தமிழ்"),
            ),
          ],
        ),
      ],
    );
  }
}
