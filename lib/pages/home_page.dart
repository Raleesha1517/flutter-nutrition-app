import 'package:flutter/material.dart';
import 'package:nutrition_app/generated/app_localizations.dart';
import 'package:nutrition_app/pages/bottom_nav_bar.dart';
import 'package:nutrition_app/pages/header_page.dart';
import 'package:nutrition_app/pages/login_page.dart';
import 'package:nutrition_app/pages/settings_page.dart';
import 'package:nutrition_app/widgets/app_purpose_text.dart';
import 'package:nutrition_app/widgets/health_carousel.dart';
import 'package:nutrition_app/widgets/info_grid_section.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _currentIndex = 0;

  final List<Widget> _pages = [
    const Center(child: Text("Home Page Content")),
    const Center(child: Text("Meals Page")),
    const Center(child: Text("Health Page")),
    const Center(child: Text("Profile Page")),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: HeaderPage(
        userName: "Raleesha", // 🔁 dynamic value
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          children: [
            const SizedBox(height: 1),

            HealthCarousel(age: 22, weight: 58, height: 90),

            const SizedBox(height: 9),

            AppPurposeText(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const LoginPage()),
                );
              },
            ),

            InfoGridSection(),
            const SizedBox(height: 9),

            MaterialButton(
              color: Theme.of(context).colorScheme.primary,
              textColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const SettingsPage()),
                );
              },
              child: Text(
                AppLocalizations.of(context)!.sex,
                style: const TextStyle(fontSize: 18),
              ),
            ),
          ],
        ),
      ),

      // AppBar(title: Text(AppLocalizations.of(context)!.appTitle)),
      bottomNavigationBar: BottomNavBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        onScan: () {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(const SnackBar(content: Text("Scan button pressed!")));
        },
      ),
    );
  }
}
