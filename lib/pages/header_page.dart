import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/locale_providers.dart';
import '../themes/theme_provider.dart';

class HeaderPage extends StatefulWidget implements PreferredSizeWidget {
  final String userName;

  const HeaderPage({super.key, required this.userName});

  @override
  Size get preferredSize => const Size.fromHeight(90);

  @override
  State<HeaderPage> createState() => _HeaderPageState();
}

class _HeaderPageState extends State<HeaderPage> {
  @override
  Widget build(BuildContext context) {
    final localeProvider = context.watch<LocaleProvider>();
    final themeProvider = context.watch<ThemeProvider>();

    return SafeArea(
      child: Container(
        margin: const EdgeInsets.all(12),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(26),
          boxShadow: const [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 10,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            /// 👦👧 Theme (Gender) Toggle - LEFT
            GestureDetector(
              onTap: () {
                context.read<ThemeProvider>().toggleTheme();
              },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.primary,
                  shape: BoxShape.circle,
                ),
                child: Image.asset(
                  themeProvider.isBoyTheme
                      ? 'lib/images/boy.png'
                      : 'lib/images/girl.png',
                  width: 22,
                  height: 22,
                  fit: BoxFit.contain,
                ),
              ),
            ),

            const SizedBox(width: 12),

            /// 👋 Hello + Name
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Hello",
                  style: TextStyle(
                    fontSize: 13,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ),
                Text(
                  widget.userName,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.inversePrimary,
                  ),
                ),
              ],
            ),

            const Spacer(),

            /// 🌍 Language Button Group
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.grey.shade200,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Row(
                children: [
                  _langButton("EN", () {
                    localeProvider.setLocale(const Locale('en'));
                  }),
                  _langButton("සිං", () {
                    localeProvider.setLocale(const Locale('si'));
                  }),
                  _langButton("தமி", () {
                    localeProvider.setLocale(const Locale('ta'));
                  }),
                ],
              ),
            ),

            const SizedBox(width: 10),

            /// 🔔 Notification Icon
            IconButton(
              onPressed: () {
                // TODO: Notification action
              },
              icon: const Icon(Icons.notifications_none),
            ),
          ],
        ),
      ),
    );
  }

  /// 🔤 Small Language Button
  Widget _langButton(String text, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 2),
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
        child: Text(
          text,
          style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
